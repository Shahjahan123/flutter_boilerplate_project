import 'package:freezed_annotation/freezed_annotation.dart';

part 'token.freezed.dart';
part 'token.g.dart';

enum TokenStatus { waiting, called, checkedIn, completed, skipped }

@freezed
class Token with _$Token {
  const factory Token({
    required String id,
    required String clinicId,
    required String patientId,
    required int number,
    required TokenStatus status,
    required DateTime createdAt,
    DateTime? calledAt,
  }) = _Token;

  factory Token.fromJson(Map<String, dynamic> json) => _$TokenFromJson(json);
}
