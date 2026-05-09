// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'token.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TokenImpl _$$TokenImplFromJson(Map<String, dynamic> json) => _$TokenImpl(
      id: json['id'] as String,
      clinicId: json['clinicId'] as String,
      patientId: json['patientId'] as String,
      number: (json['number'] as num).toInt(),
      status: $enumDecode(_$TokenStatusEnumMap, json['status']),
      createdAt: DateTime.parse(json['createdAt'] as String),
      calledAt: json['calledAt'] == null
          ? null
          : DateTime.parse(json['calledAt'] as String),
    );

Map<String, dynamic> _$$TokenImplToJson(_$TokenImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'clinicId': instance.clinicId,
      'patientId': instance.patientId,
      'number': instance.number,
      'status': _$TokenStatusEnumMap[instance.status]!,
      'createdAt': instance.createdAt.toIso8601String(),
      'calledAt': instance.calledAt?.toIso8601String(),
    };

const _$TokenStatusEnumMap = {
  TokenStatus.waiting: 'waiting',
  TokenStatus.called: 'called',
  TokenStatus.checkedIn: 'checkedIn',
  TokenStatus.completed: 'completed',
  TokenStatus.skipped: 'skipped',
};
