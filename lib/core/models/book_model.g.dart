// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'book_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BookModel _$BookModelFromJson(Map<String, dynamic> json) => BookModel(
  id: json['id'] as String?,
  title: json['title'] as String,
  author: json['author'] as String,
  imagePath: json['imagePath'] as String,
  rating: (json['rating'] as num).toDouble(),
  category: json['category'] as String,
  summary: json['summary'] as String?,
);

Map<String, dynamic> _$BookModelToJson(BookModel instance) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'author': instance.author,
  'imagePath': instance.imagePath,
  'rating': instance.rating,
  'category': instance.category,
  'summary': instance.summary,
};
