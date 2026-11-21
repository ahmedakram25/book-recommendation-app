import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/routes/app_routes.dart';


class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  // مؤشر الصفحة الحالية لنقاط التمرير (Dots Indicator)
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
          child: Column(
            children: [
              const Spacer(flex: 1),
              // صورة الغلاف مع زوايا دائرية
              ClipRRect(
                borderRadius: BorderRadius.circular(20.0),
                child: Image.asset(
                  'assets/images/intro_books.png',
                  height: 320,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),

              const SizedBox(height: 24),

              // مؤشر الصفحات (Page Indicator Dots)
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(4, (index) {
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    margin: const EdgeInsets.symmetric(horizontal: 4.0),
                    width: _currentIndex == index ? 10 : 7,
                    height: _currentIndex == index ? 10 : 7,
                    decoration: BoxDecoration(
                      color: _currentIndex == index
                          ? Colors.black
                          : Colors.grey.shade400,
                      shape: BoxShape.circle,
                    ),
                  );
                }),
              ),

              const SizedBox(height: 32),

              // العنوان الرئيسي
              const Text(
                'كتب تناسب ذوقك أنت',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                  fontFamily: 'Cairo', // تأكد من إضافة الخط في pubspec.yaml
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 12),

              // النص الفرعي التوضيحي
              Text(
                'نقترح عليك ما تحب، ونوضح لك السبب',
                style: TextStyle(
                  fontSize: 15,
                  color: Colors.grey.shade700,
                  fontFamily: 'Cairo',
                ),
                textAlign: TextAlign.center,
              ),

              const Spacer(flex: 2),

              // زر "ابدأ الآن"
              SizedBox(
                width: double.infinity,
                height: 54,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushReplacementNamed(context, AppRoutes.register);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF006B15), // اللون الأخضر المطابق للصورة
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    elevation: 0,
                  ),
                  child: const Text(
                    'ابدأ الآن',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // نص "لديك حساب؟ سجل الدخول"
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'لديك حساب؟ ',
                    style: TextStyle(
                      color: Colors.grey.shade800,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  GestureDetector(
                    onTap: () =>
                     Navigator.pushReplacementNamed(context, AppRoutes.login)
                    ,
                    child: const Text(
                      'سجل الدخول',
                      style: TextStyle(
                        color: Color(0xFF006B15),
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }
}