// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'clinic.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ClinicImpl _$$ClinicImplFromJson(Map<String, dynamic> json) => _$ClinicImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      address: json['address'] as String,
      doctorId: json['doctorId'] as String,
      assistantId: json['assistantId'] as String?,
      isOpen: json['isOpen'] as bool? ?? false,
      qrCodeData: json['qrCodeData'] as String?,
    );

Map<String, dynamic> _$$ClinicImplToJson(_$ClinicImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'address': instance.address,
      'doctorId': instance.doctorId,
      'assistantId': instance.assistantId,
      'isOpen': instance.isOpen,
      'qrCodeData': instance.qrCodeData,
    };
