class AppRoutes {
  static const String onboarding = '/';
  static const String register = '/register';
  static const String login = '/login';
  static const String mainWrapper = '/main';
  
  // تبويبات متفرعة من main
  static const String home = '/main/home';
  static const String favorites = '/main/favorites';
  static const String cart = '/main/cart';
  static const String profileScreen = '/main/profile-screen';
  
  // صفحات متفرعة بشكل منطقي مع الاحتفاظ بالمسار الجذري الكامل
  static const String account = '/main/profile-screen/account';
  static const String orders = '/main/profile-screen/orders';
  static const String payment = '/main/profile-screen/payment';
  static const String address = '/main/profile-screen/address';

  
  static const String orderInfo = '/main/profile/orders/orderInfo';
  static const String bookDetails = '/main/home/book-details';
  static const String quoteScreen = '/main/home/book-details/quote-screen';
}