import '../constants/user_roles.dart';

class AppRoutes {
  static const String splash = '/';
  static const String login = '/login';
  static const String register = '/register';
  static const String userDashboard = '/user-dashboard';
  static const String medicineSearch = '/medicine-search';
  static const String verifyOtp = '/verify-otp';

  static const String pharmacyDashboard = '/pharmacy-dashboard';
  static const String adminDashboard = '/admin-dashboard';

  static String dashboardForRole(String? role) {
    switch (UserRoles.normalize(role)) {
      case UserRoles.admin:
        return adminDashboard;
      case UserRoles.pharmacy:
        return pharmacyDashboard;
      default:
        return userDashboard;
    }
  }

  static const String apiPractice = '/api-practice';
}

