const { before, after, test } = require('node:test');
const { readFileSync } = require('node:fs');
const { strict: assert } = require('node:assert');
const {
  initializeTestEnvironment,
  assertFails,
  assertSucceeds,
} = require('@firebase/rules-unit-testing');
const {
  doc, getDoc, setDoc, updateDoc, serverTimestamp, Timestamp,
} = require('firebase/firestore');
const { ref, uploadBytes, getMetadata } = require('firebase/storage');

let env;
const projectId = 'demo-accesspak-tests';
const report = (ownerId = 'alice') => ({
  ownerId,
  placeId: 'venue-1',
  facility: 'Ramp',
  status: 'Confirmed available',
  notes: 'Ramp observed at the main entrance.',
  source: 'Field observation',
  observedAt: Timestamp.fromDate(new Date(Date.now() - 60000)),
  state: 'pending',
});

before(async () => {
  env = await initializeTestEnvironment({
    projectId,
    firestore: { rules: readFileSync('firestore.rules', 'utf8') },
    storage: { rules: readFileSync('storage.rules', 'utf8') },
  });
  await env.withSecurityRulesDisabled(async (context) => {
    await setDoc(doc(context.firestore(), 'places/venue-1'), {
      name: 'Test venue',
    });
  });
});

after(async () => {
  if (env) await env.cleanup();
});

test('public can read places but cannot write them', async () => {
  const db = env.unauthenticatedContext().firestore();
  await assertSucceeds(getDoc(doc(db, 'places/venue-1')));
  await assertFails(setDoc(doc(db, 'places/new'), { name: 'Injected' }));
});

test('owner can submit a pending report and read it', async () => {
  const db = env.authenticatedContext('alice').firestore();
  await assertSucceeds(setDoc(doc(db, 'reports/owned'), report()));
  const snapshot = await assertSucceeds(getDoc(doc(db, 'reports/owned')));
  assert.equal(snapshot.data().state, 'pending');
});

test('report cannot claim another owner, approval, or unknown venue', async () => {
  const db = env.authenticatedContext('alice').firestore();
  await assertFails(setDoc(doc(db, 'reports/forged-owner'), report('bob')));
  await assertFails(setDoc(doc(db, 'reports/forged-state'), {
    ...report(), state: 'approved',
  }));
  await assertFails(setDoc(doc(db, 'reports/missing-venue'), {
    ...report(), placeId: 'missing',
  }));
});

test('other users cannot read or approve a private report', async () => {
  const db = env.authenticatedContext('bob').firestore();
  await assertFails(getDoc(doc(db, 'reports/owned')));
  await assertFails(updateDoc(doc(db, 'reports/owned'), { state: 'approved' }));
});

test('reviewer can approve pending report but cannot edit evidence', async () => {
  const db = env.authenticatedContext('reviewer', { reviewer: true }).firestore();
  await assertSucceeds(getDoc(doc(db, 'reports/owned')));
  await assertFails(updateDoc(doc(db, 'reports/owned'), {
    notes: 'Tampered note',
  }));
  await assertSucceeds(updateDoc(doc(db, 'reports/owned'), {
    state: 'approved',
    reviewerId: 'reviewer',
    reviewedAt: serverTimestamp(),
    reviewNotes: 'Evidence checked.',
  }));
  await assertFails(updateDoc(doc(db, 'reports/owned'), { state: 'rejected' }));
});

test('report evidence upload is private, owner-bound, and image-only', async () => {
  const aliceDb = env.authenticatedContext('alice').firestore();
  await assertSucceeds(setDoc(doc(aliceDb, 'reports/photo-report'), report()));
  const alice = env.authenticatedContext('alice').storage();
  const bob = env.authenticatedContext('bob').storage();
  const path = 'reportEvidence/alice/photo-report/photo.png';
  const bytes = new Uint8Array([1, 2, 3]);
  await assertSucceeds(uploadBytes(ref(alice, path), bytes, {
    contentType: 'image/png',
  }));
  await assertSucceeds(getMetadata(ref(alice, path)));
  await assertFails(getMetadata(ref(bob, path)));
  await assertFails(uploadBytes(
    ref(bob, 'reportEvidence/alice/photo-report/other.png'), bytes,
    { contentType: 'image/png' },
  ));
  await assertFails(uploadBytes(
    ref(alice, 'reportEvidence/alice/photo-report/notes.txt'), bytes,
    { contentType: 'text/plain' },
  ));
  await assertFails(uploadBytes(
    ref(alice, 'reportEvidence/alice/missing/photo.png'), bytes,
    { contentType: 'image/png' },
  ));
});
