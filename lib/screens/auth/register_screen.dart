import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/user_roles.dart';
import '../../core/routes/app_routes.dart';
import '../../core/services/api_service.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _phone = TextEditingController();
  final _password = TextEditingController();
  final _pharmacyName = TextEditingController();
  final _longitude = TextEditingController(text: '71.5249');
  final _latitude = TextEditingController(text: '34.0151');
  bool _busy = false;
  String _role = UserRoles.user;

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _phone.dispose();
    _password.dispose();
    _pharmacyName.dispose();
    _longitude.dispose();
    _latitude.dispose();
    super.dispose();
  }

  Future<void> _register() async {
    final longitude = double.tryParse(_longitude.text.trim());
    final latitude = double.tryParse(_latitude.text.trim());
    if (_name.text.trim().isEmpty ||
        _email.text.trim().isEmpty ||
        _phone.text.trim().isEmpty ||
        _password.text.isEmpty ||
        (_role == UserRoles.pharmacy && _pharmacyName.text.trim().isEmpty) ||
        longitude == null ||
        latitude == null ||
        longitude < -180 ||
        longitude > 180 ||
        latitude < -90 ||
        latitude > 90) {
      _message('Complete each field and enter valid map coordinates.');
      return;
    }
    setState(() => _busy = true);
    try {
      await ApiService.instance.register(
        fullName: _name.text.trim(),
        email: _email.text.trim(),
        password: _password.text,
        phoneNumber: _phone.text.trim(),
        longitude: longitude,
        latitude: latitude,
        role: _role,
        pharmacyName: _pharmacyName.text.trim(),
      );
      if (!mounted) return;
      Navigator.pushNamed(context, AppRoutes.verifyOtp);
    } on ApiException catch (error) {
      _message(error.message);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _message(String value) => ScaffoldMessenger.of(
    context,
  ).showSnackBar(SnackBar(content: Text(value)));

  Widget _field(
    TextEditingController controller,
    String label,
    IconData icon, {
    TextInputType? keyboardType,
    bool secret = false,
  }) => TextField(
    controller: controller,
    keyboardType: keyboardType,
    obscureText: secret,
    decoration: InputDecoration(labelText: label, prefixIcon: Icon(icon)),
  );

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Create account')),
    body: SafeArea(
      child: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'Join MediFind',
                  style: TextStyle(
                    fontSize: 27,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Create your profile and choose the account type that fits you.',
                  style: TextStyle(color: AppColors.textSecondary),
                ),
                const SizedBox(height: 24),
                _field(_name, 'Full name', Icons.person_outline),
                const SizedBox(height: 14),
                DropdownButtonFormField<String>(
                  initialValue: _role,
                  decoration: const InputDecoration(
                    labelText: 'Choose your role',
                    prefixIcon: Icon(Icons.badge_outlined),
                  ),
                  items: const [
                    DropdownMenuItem(
                      value: UserRoles.user,
                      child: Text('User'),
                    ),
                    DropdownMenuItem(
                      value: UserRoles.pharmacy,
                      child: Text('Pharmacy Owner'),
                    ),
                    DropdownMenuItem(
                      value: UserRoles.admin,
                      child: Text('Admin'),
                    ),
                  ],
                  onChanged: (role) {
                    if (role != null) setState(() => _role = role);
                  },
                ),
                const SizedBox(height: 8),
                Text(
                  switch (_role) {
                    UserRoles.pharmacy =>
                      'Pharmacy Owners manage medicine requests, pharmacy details, and user chats.',
                    UserRoles.admin =>
                      'Admins manage demo accounts, pharmacies, requests, and chat conversations.',
                    _ =>
                      'Users search for medicines, contact pharmacies, and follow their requests.',
                  },
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ),
                if (_role == UserRoles.pharmacy) ...[
                  const SizedBox(height: 14),
                  _field(
                    _pharmacyName,
                    'Pharmacy name',
                    Icons.local_pharmacy_outlined,
                  ),
                ],
                const SizedBox(height: 14),
                _field(
                  _email,
                  'Email address',
                  Icons.email_outlined,
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: 14),
                _field(
                  _phone,
                  'Phone number',
                  Icons.phone_outlined,
                  keyboardType: TextInputType.phone,
                ),
                const SizedBox(height: 14),
                _field(_password, 'Password', Icons.lock_outline, secret: true),
                const SizedBox(height: 6),
                const Text(
                  'Use at least 8 characters with uppercase, lowercase, a number, and a symbol.',
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 18),
                const Text(
                  'Search area',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Coordinates use [longitude, latitude]. Peshawar is prefilled; edit these to your area.',
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: _field(
                        _longitude,
                        'Longitude',
                        Icons.explore_outlined,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                          signed: true,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _field(
                        _latitude,
                        'Latitude',
                        Icons.location_on_outlined,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                          signed: true,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 22),
                FilledButton(
                  onPressed: _busy ? null : _register,
                  child: _busy
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Text('Create account'),
                ),
                const SizedBox(height: 12),
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Back to sign in'),
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}

