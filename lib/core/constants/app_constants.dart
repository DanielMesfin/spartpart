class AppConstants {
  // API Endpoints
  static const String baseUrl = 'https://api.sparepartset.com/v1';
  static const String apiKey = 'your_api_key_here';
  
  // API Paths
  static const String login = '/auth/login';
  static const String register = '/auth/register';
  static const String verifyOtp = '/auth/verify-otp';
  static const String resendOtp = '/auth/resend-otp';
  static const String forgotPassword = '/auth/forgot-password';
  static const String resetPassword = '/auth/reset-password';
  static const String userProfile = '/users/me';
  static const String updateProfile = '/users/update-profile';
  
  // Parts
  static const String searchParts = '/parts/search';
  static const String partDetails = '/parts/';
  static const String compatibleParts = '/parts/compatible';
  static const String partCategories = '/parts/categories';
  
  // Garages
  static const String nearbyGarages = '/garages/nearby';
  static const String garageDetails = '/garages/';
  static const String garageServices = '/garages/services';
  static const String garageReviews = '/garages/';
  
  // Orders
  static const String createOrder = '/orders';
  static const String orderHistory = '/orders/history';
  static const String orderDetails = '/orders/';
  static const String trackOrder = '/orders/track/';
  
  // Payments
  static const String initiatePayment = '/payments/initiate';
  static const String verifyPayment = '/payments/verify';
  
  // App Constants
  static const String appName = 'SparePartsET';
  static const String appVersion = '1.0.0';
  static const String appDescription = 'One-stop automotive spare parts marketplace & services';
  
  // Storage Keys
  static const String authTokenKey = 'auth_token';
  static const String userDataKey = 'user_data';
  static const String fcmTokenKey = 'fcm_token';
  static const String isFirstLaunchKey = 'is_first_launch';
  static const String currentLocationKey = 'current_location';
  
  // Default Values
  static const int defaultPageSize = 10;
  static const int maxImageSize = 5 * 1024 * 1024; // 5MB
  static const int otpLength = 6;
  static const int otpResendTime = 60; // seconds
  
  // Error Messages
  static const String connectionError = 'No internet connection. Please check your network settings.';
  static const String serverError = 'Server error. Please try again later.';
  static const String timeoutError = 'Connection timeout. Please check your internet connection.';
  static const String unknownError = 'An unknown error occurred. Please try again.';
  
  // Validation Messages
  static const String emailRequired = 'Email is required';
  static const String invalidEmail = 'Please enter a valid email';
  static const String passwordRequired = 'Password is required';
  static const String passwordMinLength = 'Password must be at least 6 characters';
  static const String nameRequired = 'Name is required';
  static const String phoneRequired = 'Phone number is required';
  static const String invalidPhone = 'Please enter a valid phone number';
  static const String otpRequired = 'OTP is required';
  static const String invalidOtp = 'OTP must be 6 digits';
  
  // Map Constants
  static const double defaultMapZoom = 14.0;
  static const double defaultSearchRadius = 10.0; // in kilometers
  
  // App Settings
  static const bool isUnderMaintenance = false;
  static const String maintenanceMessage = 'We are currently under maintenance. We\'ll be back soon!';
  
  // Social Media Links
  static const String facebookUrl = 'https://facebook.com/sparepartset';
  static const String twitterUrl = 'https://twitter.com/sparepartset';
  static const String instagramUrl = 'https://instagram.com/sparepartset';
  static const String linkedinUrl = 'https://linkedin.com/company/sparepartset';
  
  // Support
  static const String supportEmail = 'support@sparepartset.com';
  static const String supportPhone = '+251911223344';
  static const String whatsappSupport = '+251911223344';
  
  // App Store Links
  static const String appStoreLink = 'https://apps.apple.com/app/sparepartset';
  static const String playStoreLink = 'https://play.google.com/store/apps/details?id=com.sparepartset.app';
}
