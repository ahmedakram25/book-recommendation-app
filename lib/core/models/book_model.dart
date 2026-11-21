import 'package:json_annotation/json_annotation.dart';

part 'book_model.g.dart';

@JsonSerializable()
class BookModel {
  final String? id;
  final String title;
  final String author;
  final String imagePath;
  final double rating;
  final String category; // التصنيف: تاريخ، تطوير ذات، برمجة...
  final String? summary;  // نبذة أو مقتطف عن الكتاب

  BookModel({
    this.id,
    required this.title,
    required this.author,
    required this.imagePath,
    required this.rating,
    required this.category,
    this.summary,
  });

  factory BookModel.fromJson(Map<String, dynamic> json) =>
      _$BookModelFromJson(json);

  Map<String, dynamic> toJson() => _$BookModelToJson(this);
}