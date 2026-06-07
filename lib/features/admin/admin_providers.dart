import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mystery_shared/mystery_shared.dart';

import 'admin_repository.dart';

final adminRepositoryProvider = Provider<AdminCaseRepository>(
  (ref) => AdminCaseRepository(FirebaseFirestore.instance),
);

final pendingCasesProvider = StreamProvider<List<MysteryCase>>((ref) {
  return ref.watch(adminRepositoryProvider).watchPendingCases();
});

final adminCluesProvider =
    FutureProvider.family<List<Clue>, String>((ref, caseId) {
  return ref.watch(adminRepositoryProvider).getClues(caseId);
});

final adminSuspectsProvider =
    FutureProvider.family<List<Suspect>, String>((ref, caseId) {
  return ref.watch(adminRepositoryProvider).getSuspects(caseId);
});
