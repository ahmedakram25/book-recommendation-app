// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserModel _$UserModelFromJson(Map<String, dynamic> json) => UserModel(
  uid: json['uid'] as String?,
  name: json['name'] as String?,
  email: json['email'] as String?,
  phone: json['phone'] as String?,
  address: (json['address'] as List<dynamic>?)
      ?.map((e) => AddressModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  preferredGenres: (json['preferredGenres'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  favoriteAuthor: json['favoriteAuthor'] as String?,
);

Map<String, dynamic> _$UserModelToJson(UserModel instance) => <String, dynamic>{
  'uid': instance.uid,
  'name': instance.name,
  'email': instance.email,
  'phone': instance.phone,
  'address': instance.address?.map((e) => e.toJson()).toList(),
  'preferredGenres': instance.preferredGenres,
  'favoriteAuthor': instance.favoriteAuthor,
};
