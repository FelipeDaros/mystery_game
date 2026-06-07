import 'package:freezed_annotation/freezed_annotation.dart';

part 'accusation.freezed.dart';
part 'accusation.g.dart';

@freezed
class Accusation with _$Accusation {
  const factory Accusation({
    required String caseId,
    required String playerId,
    required String culpritSuspectId,
    required String motive,
    required String method,
    required DateTime submittedAt,
    @Default(false) bool isCorrect,
    @Default(0) int attemptNumber,
  }) = _Accusation;

  factory Accusation.fromJson(Map<String, dynamic> json) =>
      _$AccusationFromJson(json);
}
