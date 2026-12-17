import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'admin_dashboard.dart';

/// Reads and moderates cloud records for a custom-claim administrator.
/// Firestore rules remain the authorization boundary for every operation.
class FirestoreAdminRepository implements AdminRepository {
  const FirestoreAdminRepository({required this.auth, required this.firestore});

  final FirebaseAuth auth;
  final FirebaseFirestore firestore;

  @override
  Future<bool> isAuthorized() async {
    final user = auth.currentUser;
    if (user == null) return false;
    final token = await user.getIdTokenResult();
    return token.claims?['admin'] == true;
  }

  Future<String> _requireAdmin() async {
    final user = auth.currentUser;
    if (user == null || !await isAuthorized()) {
      throw StateError('An administrator account is required.');
    }
    return user.uid;
  }

  @override
  Future<AdminSnapshot> loadSnapshot() async {
    await _requireAdmin();
    final users = await firestore.collection('users').limit(200).get();
    final venues = await firestore.collection('places').limit(200).get();
    final assessments = await firestore
        .collection('reports')
        .where('state', isEqualTo: 'pending')
        .limit(200)
        .get();
    final reportedContent = await firestore
        .collection('contentReports')
        .where('state', isEqualTo: 'pending')
        .limit(200)
        .get();
    final claims = await firestore
        .collection('businessClaims')
        .where('state', isEqualTo: 'pending')
        .limit(200)
        .get();
    return AdminSnapshot(
      users: users.docs
          .map((doc) {
            final data = doc.data();
            return AdminUserRecord(
              doc.id,
              _nonEmpty(data['displayName']) ?? doc.id,
              _nonEmpty(data['role']) ?? 'contributor',
            );
          })
          .toList(growable: false),
      venues: venues.docs
          .map((doc) {
            final data = doc.data();
            return AdminVenueRecord(
              doc.id,
              _nonEmpty(data['name']) ?? doc.id,
              _nonEmpty(data['city']) ?? '',
            );
          })
          .toList(growable: false),
      assessments: assessments.docs
          .map((doc) {
            final data = doc.data();
            return AdminQueueRecord(
              id: doc.id,
              title:
                  '${_nonEmpty(data['facility']) ?? 'Facility'} at ${_nonEmpty(data['placeId']) ?? 'venue'}',
              detail: _nonEmpty(data['notes']) ?? 'No notes supplied',
              submittedAt: _date(data['createdAt'] ?? data['observedAt']),
            );
          })
          .toList(growable: false),
      reportedContent: reportedContent.docs
          .map((doc) {
            final data = doc.data();
            return AdminQueueRecord(
              id: doc.id,
              title: _nonEmpty(data['title']) ?? 'Reported content',
              detail: _nonEmpty(data['reason']) ?? 'No reason supplied',
              submittedAt: _date(data['createdAt']),
            );
          })
          .toList(growable: false),
      businessClaims: claims.docs
          .map((doc) {
            final data = doc.data();
            return AdminQueueRecord(
              id: doc.id,
              title: 'Claim for ${_nonEmpty(data['venueId']) ?? 'venue'}',
              detail:
                  'Submitted by ${_nonEmpty(data['ownerId']) ?? 'unknown account'}',
              submittedAt: _date(data['createdAt']),
            );
          })
          .toList(growable: false),
    );
  }

  @override
  Future<void> decideAssessment(
    String id,
    AdminDecision decision,
    String reason,
  ) => _decide(
    collection: 'reports',
    id: id,
    state: decision == AdminDecision.approve ? 'approved' : 'rejected',
    reason: reason,
  );

  @override
  Future<void> decideBusinessClaim(
    String id,
    AdminDecision decision,
    String reason,
  ) => _decide(
    collection: 'businessClaims',
    id: id,
    state: decision == AdminDecision.approve ? 'approved' : 'rejected',
    reason: reason,
  );

  @override
  Future<void> resolveReportedContent(String id, String reason) => _decide(
    collection: 'contentReports',
    id: id,
    state: 'resolved',
    reason: reason,
  );

  Future<void> _decide({
    required String collection,
    required String id,
    required String state,
    required String reason,
  }) async {
    final reviewerId = await _requireAdmin();
    final trimmed = reason.trim();
    if (id.isEmpty || trimmed.length < 10 || trimmed.length > 1000) {
      throw const FormatException(
        'A valid record and audit reason are required.',
      );
    }
    final reference = firestore.collection(collection).doc(id);
    await firestore.runTransaction((transaction) async {
      final record = await transaction.get(reference);
      if (!record.exists || record.data()?['state'] != 'pending') {
        throw StateError('This submission is no longer pending.');
      }
      transaction.update(reference, {
        'state': state,
        'reviewerId': reviewerId,
        'reviewedAt': FieldValue.serverTimestamp(),
        'reviewNotes': trimmed,
      });
    });
  }
}

String? _nonEmpty(Object? value) {
  if (value is! String) return null;
  final text = value.trim();
  return text.isEmpty ? null : text;
}

DateTime _date(Object? value) => value is Timestamp
    ? value.toDate()
    : DateTime.fromMillisecondsSinceEpoch(0, isUtc: true);
