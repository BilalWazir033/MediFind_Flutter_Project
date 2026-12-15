import 'package:material_ui/material_ui.dart';

import 'core/routes/app_routes.dart';
import 'core/theme/app_theme.dart';

import 'screens/splash/splash_screen.dart';
import 'screens/auth/login_screen.dart';
import 'screens/auth/register_screen.dart';
import 'screens/home/home_screen.dart';
import 'screens/medicines/medicine_search_screen.dart';
import 'screens/auth/otp_verification_screen.dart';
import 'screens/pharmacy/pharmacy_dashboard_screen.dart';
import 'screens/admin/admin_dashboard_screen.dart';

class MediFindApp extends StatelessWidget {
  const MediFindApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MediFind',

      debugShowCheckedModeBanner: false,

      theme: AppTheme.lightTheme,

      initialRoute: AppRoutes.splash,

      routes: {
        AppRoutes.splash: (context) => const SplashScreen(),
        AppRoutes.login: (context) => const LoginScreen(),
        AppRoutes.register: (context) => const RegisterScreen(),
        AppRoutes.userDashboard: (context) => const HomeScreen(),
        AppRoutes.medicineSearch: (context) => const MedicineSearchScreen(),
        AppRoutes.verifyOtp: (context) => const OtpVerificationScreen(),
        AppRoutes.pharmacyDashboard: (context) =>
            const PharmacyDashboardScreen(),
        AppRoutes.adminDashboard: (context) => const AdminDashboardScreen(),
      },
    );
  }
}

