// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';
import 'package:flutter_application_1/core/models/address_model.dart';
import 'package:flutter_application_1/core/models/book_model.dart';
import 'package:json_annotation/json_annotation.dart';

part 'user_model.g.dart';

@JsonSerializable(explicitToJson: true)
class UserModel {
  final String? uid;
  final String? name;
  final String? email;
  final String? phone;
  final List<AddressModel>? address;
  final List<String>? preferredGenres;
  final String? favoriteAuthor;

  UserModel({
    this.uid,
    this.name,
    this.email,
    this.phone,
    this.address,
    this.preferredGenres,
    this.favoriteAuthor,
  });

  factory UserModel.fromJson(Map<String,dynamic> json) => _$UserModelFromJson(json);

  Map<String, dynamic> toJson() => _$UserModelToJson(this);


  UserModel copyWith({
    String? uid,
    String? name,
    String? email,
    String? phone,
    List<AddressModel>? address,
    List<String>? preferredGenres,
    String? favoriteAuthor,
  }) {
    return UserModel(
      uid: uid ?? this.uid,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      address: address ?? this.address,
      preferredGenres: preferredGenres ?? this.preferredGenres,
      favoriteAuthor: favoriteAuthor ?? this.favoriteAuthor,
    );
  }
}
