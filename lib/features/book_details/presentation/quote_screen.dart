import 'package:flutter/material.dart';

class QuoteScreen extends StatelessWidget {
  const QuoteScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE4F9E0), // لون الخلفية الأخضر الفاتح
      body: SafeArea(
        child: Directionality(
          textDirection: TextDirection.rtl, // تحديد اتجاه النص ليكون عربي
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // الشريط العلوي (زر الرجوع وزر المشاركة)
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // زر السهم
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: IconButton(
                        icon: const Icon(Icons.arrow_back, color: Colors.black),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ),
                    // زر المشاركة
                    Container(
                      decoration: const BoxDecoration(
                        color: Color(0xFF007500),
                        shape: BoxShape.circle,
                      ),
                      child: IconButton(
                        icon: const Icon(Icons.ios_share, color: Colors.white),
                        onPressed: () {},
                      ),
                    ),
                  ],
                ),
                
                const SizedBox(height: 32),
                
                // العنوان الرئيسي
                const Text(
                  'كل إنسان له أربع أعين',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                    color: Colors.black87,
                  ),
                ),
                
                const SizedBox(height: 24),
                
                // النص (المحتوى)
                const Text(
                  'ذكر ابن كثير رحمه الله في كتابة :\nقال خالد بن سعدان الكلاعي: ما من عبد إلا وله أربع أعين، عينان في وجهه يبصر بهما أمر دنياه، وعينان في قلبه يبصر بهما أمر آخرته، فإذا أراد الله بالعبد خيرا فتح عينيه اللتين في قلبه فأبصر بهما أمر آخرته وهما غيب، فأمن الغيب بالغيب، وإذا أراد الله بالعبد خلاف ذلك ترك العبد القلب على ما هو عليه، فتراه ينظر فلا ينتفع، فإذا نظر بقلبه انتفع',
                  style: TextStyle(
                    fontSize: 15,
                    height: 1.8, // تباعد الأسطر
                    color: Colors.black87,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                
                const SizedBox(height: 24),
                
                // المصدر
                const Text(
                  'المصدر: البداية والنهاية - ابن كثير.',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.black54,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                
                const Spacer(),
                
                // الأزرار السفلية
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF282A3A), // لون الزر الداكن
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onPressed: () {},
                    child: const Text(
                      'أقرأ مقتطفًا اخر',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                
                const SizedBox(height: 16),
                
                Row(
                  children: [
                    Expanded(
                      child: SizedBox(
                        height: 56,
                        child: OutlinedButton(
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: Colors.black87, width: 1.5),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          onPressed: () {},
                          child: const Text(
                            'اشترِ',
                            style: TextStyle(
                              color: Colors.black87,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: SizedBox(
                        height: 56,
                        child: OutlinedButton(
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: Colors.black87, width: 1.5),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          onPressed: () {},
                          child: const Text(
                            'أضف للمكتبة',
                            style: TextStyle(
                              color: Colors.black87,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }
}