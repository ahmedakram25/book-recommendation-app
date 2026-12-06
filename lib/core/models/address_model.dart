import 'package:json_annotation/json_annotation.dart';

part 'address_model.g.dart';
@JsonSerializable()
class AddressModel {
  final String title;
  final String city;
  final String street;
  final String phone;

  const AddressModel({
    required this.title,
    required this.city,
    required this.street,
    required this.phone,
  });

  factory AddressModel.fromJson(Map<String, dynamic> json) =>
      _$AddressModelFromJson(json);

  Map<String, dynamic> toJson() => _$AddressModelToJson(this);
}