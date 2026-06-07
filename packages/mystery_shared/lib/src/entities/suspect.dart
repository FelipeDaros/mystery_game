import 'package:freezed_annotation/freezed_annotation.dart';

part 'suspect.freezed.dart';
part 'suspect.g.dart';

@freezed
class Suspect with _$Suspect {
  const factory Suspect({
    required String id,
    required String caseId,
    required String name,
    required String role,
    required String avatarAsset,
    required String initialStatement,
    required bool hasOpportunity,
    required bool hasMotive,
    @Default([]) List<String> dialogueKeys,
  }) = _Suspect;

  factory Suspect.fromJson(Map<String, dynamic> json) =>
      _$SuspectFromJson(json);
}
