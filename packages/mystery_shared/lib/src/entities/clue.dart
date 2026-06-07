import 'package:freezed_annotation/freezed_annotation.dart';

part 'clue.freezed.dart';
part 'clue.g.dart';

enum ClueType { physical, testimonial, documentary }

@freezed
class Clue with _$Clue {
  const factory Clue({
    required String id,
    required String caseId,
    required String title,
    required String description,
    required ClueType type,
    required int weight, // relevância na acusação final (1-3)
    String? imageAsset,
    String? locationId,
  }) = _Clue;

  factory Clue.fromJson(Map<String, dynamic> json) => _$ClueFromJson(json);
}
