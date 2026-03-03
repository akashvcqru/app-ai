/// API URL configuration
class AppUrl {
  // Base configuration
  static const String compId = 'DEFAULT_COMP_ID';
  
  // Add your API endpoints here
  static const String baseUrl = 'https://api.example.com';
  
  // Auth endpoints
  static const String login = '$baseUrl/auth/login';
  static const String logout = '$baseUrl/auth/logout';
  static const String verifyOtp = '$baseUrl/auth/verify-otp';
  
  // User endpoints
  static const String userProfile = '$baseUrl/user/profile';
  static const String userData = '$baseUrl/user/data';
  
  // Add more endpoints as needed
}
