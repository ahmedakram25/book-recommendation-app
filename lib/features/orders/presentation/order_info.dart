import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/models/book_model.dart';
import 'package:flutter_application_1/core/routes/app_routes.dart';
// عدّل المسار ده حسب مكان الـ BookModel عندك

class OrderInfoScreen extends StatelessWidget {
  final Set<BookModel> books;

  const OrderInfoScreen({super.key, required this.books});
  
  
  static const Color _green = Color(0xFF006B15);

  @override
  Widget build(BuildContext context) {
    final booksList = books.toList();
        
    return Scaffold(
      appBar: AppBar(
        title: const Text('تفاصيل الطلب'),
        centerTitle: true,
      ),
      body: booksList.isEmpty
          ? const Center(
              child: Text(
                'لا توجد كتب في هذا الطلب',
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
            )
          : Column(
              children: [
                // ملخص الطلب
                Container(
                  width: double.infinity,
                  margin: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE0F9E5),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'عدد الكتب',
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.w600),
                      ),
                      Text(
                        '${booksList.length}',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: _green,
                        ),
                      ),
                    ],
                  ),
                ),

                // قائمة الكتب
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: booksList.length,
                    itemBuilder: (context, index) {
                      final book = booksList[index];
                      return GestureDetector(
                        onTap: () => Navigator.pushNamed(
                          context,
                          AppRoutes.bookDetails,
                          arguments: book,
                        ),
                        child: Card(
                          margin: const EdgeInsets.only(bottom: 12),
                          elevation: 2,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: ListTile(
                            contentPadding: const EdgeInsets.all(8),
                            leading: ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: Container(
                                width: 50,
                                height: 70,
                                color: Colors.grey.shade300,
                                child: Image.network(
                                  book.imagePath,
                                  fit: BoxFit.cover,
                                  errorBuilder: (_, __, ___) => const Icon(
                                    Icons.menu_book,
                                    color: Colors.grey,
                                  ),
                                ),
                              ),
                            ),
                            title: Text(
                              book.title,
                              style:
                                  const TextStyle(fontWeight: FontWeight.bold),
                            ),
                            subtitle: Text(
                              book.author,
                              style: const TextStyle(color: Colors.grey),
                            ),
                            trailing: Text(
                              '#${index + 1}',
                              style: const TextStyle(color: Colors.grey),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
    );
  }
}