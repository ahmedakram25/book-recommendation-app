// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'address_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AddressModel _$AddressModelFromJson(Map<String, dynamic> json) => AddressModel(
  title: json['title'] as String,
  city: json['city'] as String,
  street: json['street'] as String,
  phone: json['phone'] as String,
);

Map<String, dynamic> _$AddressModelToJson(AddressModel instance) =>
    <String, dynamic>{
      'title': instance.title,
      'city': instance.city,
      'street': instance.street,
      'phone': instance.phone,
    };
