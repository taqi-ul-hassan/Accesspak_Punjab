import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'business_workflow.dart';

BusinessSubmissionStatus businessStatusFromData(Object? value) =>
    switch (value) {
      'approved' => BusinessSubmissionStatus.approved,
      'rejected' => BusinessSubmissionStatus.rejected,
      _ => BusinessSubmissionStatus.pending,
    };

/// Firestore-backed business submissions. Security rules remain authoritative;
/// all client checks here are for clear errors and responsive UI only.
class FirestoreBusinessWorkflowRepository
    implements BusinessWorkflowRepository {
  FirestoreBusinessWorkflowRepository({
    required this.auth,
    required this.firestore,
  });

  final FirebaseAuth auth;
  final FirebaseFirestore firestore;

  User _requireUser() {
    final user = auth.currentUser;
    if (user == null) throw StateError('Sign in to manage venue claims.');
    return user;
  }

  String _claimId(String uid, String venueId) => '${uid}_$venueId';

  @override
  Future<String?> currentOwnerId() async => auth.currentUser?.uid;

  @override
  Future<List<BusinessClaimRecord>> claimsForCurrentOwner() async {
    final uid = _requireUser().uid;
    final snapshot = await firestore
        .collection('businessClaims')
        .where('ownerId', isEqualTo: uid)
        .get();
    return snapshot.docs
        .map((document) {
          final data = document.data();
          return BusinessClaimRecord(
            id: document.id,
            venueId: data['venueId'] as String? ?? '',
            ownerId: data['ownerId'] as String? ?? '',
            status: businessStatusFromData(data['state']),
          );
        })
        .toList(growable: false);
  }

  @override
  Future<List<BusinessUpdateRecord>> updatesForCurrentOwner() async {
    final uid = _requireUser().uid;
    final snapshot = await firestore
        .collection('businessUpdates')
        .where('ownerId', isEqualTo: uid)
        .get();
    return snapshot.docs
        .map((document) {
          final data = document.data();
          return BusinessUpdateRecord(
            id: document.id,
            venueId: data['venueId'] as String? ?? '',
            ownerId: data['ownerId'] as String? ?? '',
            feature: data['feature'] as String? ?? '',
            status: businessStatusFromData(data['state']),
          );
        })
        .toList(growable: false);
  }

  @override
  Future<String> submitClaim(
    String venueId,
    String relationshipEvidence,
  ) async {
    final uid = _requireUser().uid;
    final cleanVenueId = venueId.trim();
    final cleanEvidence = relationshipEvidence.trim();
    if (cleanVenueId.isEmpty ||
        cleanVenueId.contains('/') ||
        cleanEvidence.length < 20) {
      throw const FormatException(
        'Choose a venue and explain your relationship.',
      );
    }
    final claim = firestore
        .collection('businessClaims')
        .doc(_claimId(uid, cleanVenueId));
    await claim.set({
      'ownerId': uid,
      'venueId': cleanVenueId,
      'relationshipEvidence': cleanEvidence,
      'state': 'pending',
      'createdAt': FieldValue.serverTimestamp(),
    });
    return claim.id;
  }

  @override
  Future<String> submitUpdate(
    String venueId,
    String feature,
    String observation,
    String notes,
  ) async {
    final uid = _requireUser().uid;
    final cleanVenueId = venueId.trim();
    final cleanFeature = feature.trim();
    final cleanNotes = notes.trim();
    if (cleanVenueId.isEmpty ||
        cleanVenueId.contains('/') ||
        cleanFeature.isEmpty ||
        cleanNotes.length < 10) {
      throw const FormatException(
        'Provide the venue, feature and observation notes.',
      );
    }
    if (observation != 'available' && observation != 'unavailable') {
      throw const FormatException(
        'Observation must be available or unavailable.',
      );
    }
    final claim = await firestore
        .collection('businessClaims')
        .doc(_claimId(uid, cleanVenueId))
        .get();
    if (claim.data()?['ownerId'] != uid ||
        claim.data()?['state'] != 'approved') {
      throw StateError('An approved venue claim is required.');
    }
    final update = firestore.collection('businessUpdates').doc();
    await update.set({
      'ownerId': uid,
      'venueId': cleanVenueId,
      'feature': cleanFeature,
      'observation': observation,
      'notes': cleanNotes,
      'state': 'pending',
      'createdAt': FieldValue.serverTimestamp(),
    });
    return update.id;
  }
}
