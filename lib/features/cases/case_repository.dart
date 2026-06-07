import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:mystery_shared/mystery_shared.dart';

class FirestoreCaseRepository implements CaseRepository {
  FirestoreCaseRepository(this._db);

  final FirebaseFirestore _db;

  @override
  Future<List<MysteryCase>> getCases() async {
    final snapshot = await _db
        .collection('cases')
        .where('reviewStatus', isEqualTo: 'approved')
        .get();
    return snapshot.docs.map(_docToCase).toList();
  }

  @override
  Future<MysteryCase?> getCaseById(String id) async {
    final doc = await _db.collection('cases').doc(id).get();
    if (!doc.exists) return null;
    return _docToCase(doc);
  }

  Future<List<Clue>> getClues(String caseId) async {
    final snapshot = await _db
        .collection('cases')
        .doc(caseId)
        .collection('clues')
        .get();
    return snapshot.docs.map((doc) => Clue.fromJson(doc.data())).toList();
  }

  Future<List<Suspect>> getSuspects(String caseId) async {
    final snapshot = await _db
        .collection('cases')
        .doc(caseId)
        .collection('suspects')
        .get();
    return snapshot.docs.map((doc) => Suspect.fromJson(doc.data())).toList();
  }

  MysteryCase _docToCase(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data()!;
    return MysteryCase.fromJson({...data, 'id': doc.id});
  }
}
