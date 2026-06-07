import '../entities/mystery_case.dart';

abstract interface class CaseRepository {
  Future<List<MysteryCase>> getCases();
  Future<MysteryCase?> getCaseById(String id);
}
