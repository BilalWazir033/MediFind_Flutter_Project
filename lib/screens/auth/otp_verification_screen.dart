import 'package:material_ui/material_ui.dart';

import '../../core/routes/app_routes.dart';
import '../../core/services/api_service.dart';

class OtpVerificationScreen extends StatefulWidget {
  const OtpVerificationScreen({super.key});

  @override
  State<OtpVerificationScreen> createState() => _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends State<OtpVerificationScreen> {
  final _otp = TextEditingController();
  bool _busy = false;

  @override
  void dispose() {
    _otp.dispose();
    super.dispose();
  }

  Future<void> _verify() async {
    final value = _otp.text.trim();
    if (!RegExp(r'^\d{6}$').hasMatch(value)) {
      _message('Enter the 6-digit code from your email.');
      return;
    }
    setState(() => _busy = true);
    try {
      await ApiService.instance.verifyOtp(value);
      if (!mounted) return;
      if (!ApiService.useApi && ApiService.instance.currentUser != null) {
        final route = AppRoutes.dashboardForRole(
          ApiService.instance.currentUser?['Role']?.toString(),
        );
        Navigator.pushNamedAndRemoveUntil(context, route, (_) => false);
        return;
      }
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Email verified. Sign in to continue.')),
      );
      Navigator.popUntil(context, (route) => route.isFirst);
    } on ApiException catch (error) {
      _message(error.message);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _message(String value) => ScaffoldMessenger.of(
    context,
  ).showSnackBar(SnackBar(content: Text(value)));

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Verify email')),
    body: Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Icon(Icons.mark_email_read_outlined, size: 54),
              const SizedBox(height: 18),
              const Text(
                'Enter your verification code',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text(
                ApiService.useApi
                    ? 'We sent a six-digit OTP to the email you used to register.'
                    : 'Demo mode code: 123456. Verification opens the dashboard for the role you selected.',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              TextField(
                controller: _otp,
                keyboardType: TextInputType.number,
                maxLength: 6,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 24,
                  letterSpacing: 10,
                  fontWeight: FontWeight.bold,
                ),
                decoration: const InputDecoration(
                  labelText: '6-digit OTP',
                  counterText: '',
                ),
              ),
              const SizedBox(height: 20),
              FilledButton(
                onPressed: _busy ? null : _verify,
                child: _busy
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Text('Verify email'),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

