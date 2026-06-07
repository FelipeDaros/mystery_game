import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:mystery_shared/mystery_shared.dart';

class AdminCaseRepository {
  AdminCaseRepository(this._db);

  final FirebaseFirestore _db;

  Stream<List<MysteryCase>> watchPendingCases() {
    return _db
        .collection('cases')
        .where('reviewStatus', isEqualTo: 'pendingReview')
        .snapshots()
        .map((snap) => snap.docs.map(_docToCase).toList());
  }

  Future<List<Clue>> getClues(String caseId) async {
    final snap = await _db
        .collection('cases')
        .doc(caseId)
        .collection('clues')
        .get();
    return snap.docs.map((d) => Clue.fromJson(d.data())).toList();
  }

  Future<List<Suspect>> getSuspects(String caseId) async {
    final snap = await _db
        .collection('cases')
        .doc(caseId)
        .collection('suspects')
        .get();
    return snap.docs.map((d) => Suspect.fromJson(d.data())).toList();
  }

  Future<void> approveCase(String caseId) async {
    await _db.collection('cases').doc(caseId).update({
      'reviewStatus': 'approved',
      'reviewNote': null,
    });
  }

  Future<void> rejectCase(String caseId, String note) async {
    await _db.collection('cases').doc(caseId).update({
      'reviewStatus': 'rejected',
      'reviewNote': note,
    });
  }

  MysteryCase _docToCase(DocumentSnapshot<Map<String, dynamic>> doc) {
    return MysteryCase.fromJson({...doc.data()!, 'id': doc.id});
  }
}
