import 'package:dio/dio.dart';

class RecommendationRepository {
  final Dio _dio = Dio();
  
  static const String baseUrl = 'https://underarm-spree-geriatric.ngrok-free.dev'; // http://10.0.2.2:8000 https://underarm-spree-geriatric.ngrok-free.dev

  Future<List<dynamic>> getRecommendedBooks({
    required List<String> genres, 
    String? author,
  }) async {
    try {
      final response = await _dio.post( // تم التعديل من get إلى post
        '$baseUrl/recommend', // تم دمج الـ baseUrl مع المسار
        data: {
          "preferred_genres": genres,
          "favorite_author": author,
        },
      );
      
      // إرجاع قائمة الكتب من استجابة الموديل (تأكد من شكل الرد من الموديل)
      return response.data; 
    } catch (e) {
      throw Exception('فشل في الاتصال بالموديل: $e');
    }
  }
}
