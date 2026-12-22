import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/user_roles.dart';
import '../../core/routes/app_routes.dart';
import '../../core/services/api_service.dart';
import '../chat/chat_inbox_screen.dart';
import '../pharmacy/pharmacy_directory_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            Icon(Icons.local_pharmacy_rounded, color: AppColors.primary),
            SizedBox(width: 8),
            Text('MediFind', style: TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Sign out',
            onPressed: () async {
              await ApiService.instance.logout();
              if (context.mounted) {
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  AppRoutes.login,
                  (_) => false,
                );
              }
            },
            icon: const Icon(Icons.logout_rounded),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
          children: [
            Text(
              'Welcome, ${ApiService.instance.currentUser?['FullName'] ?? 'MediFind user'}',
              style: TextStyle(color: AppColors.textSecondary),
            ),
            const SizedBox(height: 3),
            Text(
              'Account type · ${UserRoles.label(ApiService.instance.currentUser?['Role']?.toString())}',
              style: const TextStyle(
                color: AppColors.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Find your medicine',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 18),
            InkWell(
              borderRadius: BorderRadius.circular(14),
              onTap: () =>
                  Navigator.pushNamed(context, AppRoutes.medicineSearch),
              child: IgnorePointer(
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Search medicines or health products',
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: const Icon(Icons.tune_rounded),
                    filled: true,
                    fillColor: AppColors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: const BorderSide(color: AppColors.border),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: const BorderSide(color: AppColors.border),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Nearby pharmacy',
                          style: TextStyle(color: Colors.white70),
                        ),
                        SizedBox(height: 7),
                        Text(
                          'Find what you need,\nclose to home.',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 19,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 12),
                        Row(
                          children: [
                            Icon(
                              Icons.location_on_outlined,
                              color: Colors.white,
                              size: 18,
                            ),
                            SizedBox(width: 4),
                            Text(
                              'Peshawar, Pakistan',
                              style: TextStyle(color: Colors.white),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Icon(
                    Icons.local_pharmacy_rounded,
                    color: Colors.white,
                    size: 58,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 26),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Quick access',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                TextButton(
                  onPressed: () =>
                      Navigator.pushNamed(context, AppRoutes.medicineSearch),
                  child: const Text('Search'),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: _CategoryTile(
                    icon: Icons.medication_outlined,
                    label: 'Medicines',
                    tint: const Color(0xFFE8F5EE),
                    onTap: () => Navigator.pushNamed(context, AppRoutes.medicineSearch),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _CategoryTile(
                    icon: Icons.local_pharmacy_outlined,
                    label: 'Pharmacies',
                    tint: const Color(0xFFFFF1E8),
                    onTap: () => Navigator.push(context, MaterialPageRoute<void>(
                      builder: (_) => const PharmacyDirectoryScreen(),
                    )),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _CategoryTile(
                    icon: Icons.forum_outlined,
                    label: 'Chats',
                    tint: const Color(0xFFEAF0FF),
                    onTap: () => Navigator.push(context, MaterialPageRoute<void>(
                      builder: (_) => const ChatInboxScreen(),
                    )),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Popular searches',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                TextButton(
                  onPressed: () =>
                      Navigator.pushNamed(context, AppRoutes.medicineSearch),
                  child: const Text('View all'),
                ),
              ],
            ),
            const _PopularMedicineCard(
              name: 'Paracetamol 500mg',
              description: 'Pain relief · Pack of 20',
              pharmacies: 'Tap to check nearby availability',
              icon: Icons.medication_rounded,
            ),
            const SizedBox(height: 10),
            const _PopularMedicineCard(
              name: 'Vitamin C 1000mg',
              description: 'Supplement · Pack of 30',
              pharmacies: 'Tap to check nearby availability',
              icon: Icons.health_and_safety_outlined,
            ),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: 0,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.search_rounded),
            label: 'Search',
          ),
          NavigationDestination(
            icon: Icon(Icons.local_pharmacy_outlined),
            label: 'Pharmacy',
          ),
          NavigationDestination(
            icon: Icon(Icons.forum_outlined),
            label: 'Chats',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
        onDestinationSelected: (index) {
          if (index == 1) {
            Navigator.pushNamed(context, AppRoutes.medicineSearch);
          }
          if (index == 2) {
            Navigator.push(
              context,
              MaterialPageRoute<void>(
                builder: (_) => const PharmacyDirectoryScreen(),
              ),
            );
          }
          if (index == 3) {
            Navigator.push(
              context,
              MaterialPageRoute<void>(builder: (_) => const ChatInboxScreen()),
            );
          }
          if (index == 4) {
            final user =
                ApiService.instance.currentUser ?? const <String, dynamic>{};
            showDialog<void>(
              context: context,
              builder: (dialogContext) => AlertDialog(
                title: const Text('Your account'),
                content: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${user['FullName'] ?? 'MediFind user'}\n${user['Email'] ?? ''}',
                    ),
                    const SizedBox(height: 14),
                    Text(
                      'Your role: ${UserRoles.label(user['Role']?.toString())}',
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 8),
                    const Text('MediFind account types'),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 6,
                      runSpacing: 4,
                      children: UserRoles.choices
                          .map(
                            (role) => Chip(label: Text(UserRoles.label(role))),
                          )
                          .toList(),
                    ),
                  ],
                ),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(dialogContext),
                    child: const Text('Close'),
                  ),
                ],
              ),
            );
          }
        },
      ),
    );
  }
}

class _CategoryTile extends StatelessWidget {
  const _CategoryTile({
    required this.icon,
    required this.label,
    required this.tint,
    required this.onTap,
  });
  final IconData icon;
  final String label;
  final Color tint;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap,
    borderRadius: BorderRadius.circular(16),
    child: Container(
    padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 6),
    decoration: BoxDecoration(
      color: AppColors.white,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: AppColors.border),
    ),
    child: Column(
      children: [
        CircleAvatar(
          backgroundColor: tint,
          child: Icon(icon, color: AppColors.primary),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
        ),
      ],
    ),
    ),
  );
}

class _PopularMedicineCard extends StatelessWidget {
  const _PopularMedicineCard({
    required this.name,
    required this.description,
    required this.pharmacies,
    required this.icon,
  });
  final String name, description, pharmacies;
  final IconData icon;

  @override
  Widget build(BuildContext context) => Card(
    elevation: 0,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16),
      side: const BorderSide(color: AppColors.border),
    ),
    child: ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
      leading: CircleAvatar(
        backgroundColor: AppColors.background,
        child: Icon(icon, color: AppColors.primary),
      ),
      title: Text(name, style: const TextStyle(fontWeight: FontWeight.w600)),
      subtitle: Text(
        '$description\n$pharmacies',
        style: const TextStyle(height: 1.5),
      ),
      isThreeLine: true,
      trailing: const Icon(Icons.chevron_right),
      onTap: () => Navigator.pushNamed(context, AppRoutes.medicineSearch),
    ),
  );
}

