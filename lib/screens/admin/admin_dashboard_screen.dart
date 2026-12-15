import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/user_roles.dart';
import '../../core/routes/app_routes.dart';
import '../../core/services/api_service.dart';
import '../chat/chat_screen.dart';

class AdminDashboardScreen extends StatefulWidget {
  const AdminDashboardScreen({super.key});

  @override
  State<AdminDashboardScreen> createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends State<AdminDashboardScreen> {
  int _selectedIndex = 0;

  Future<void> _logout() async {
    await ApiService.instance.logout();
    if (mounted) {
      Navigator.pushNamedAndRemoveUntil(context, AppRoutes.login, (_) => false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final titles = [
      'Admin overview',
      'Accounts',
      'Pharmacies',
      'Requests',
      'Chats',
    ];
    return Scaffold(
      appBar: AppBar(
        title: Text(titles[_selectedIndex]),
        actions: [
          IconButton(
            tooltip: 'Sign out',
            onPressed: _logout,
            icon: const Icon(Icons.logout_rounded),
          ),
        ],
      ),
      body: SafeArea(child: _buildSection()),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) =>
            setState(() => _selectedIndex = index),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.dashboard_outlined),
            label: 'Overview',
          ),
          NavigationDestination(
            icon: Icon(Icons.people_outline),
            label: 'Accounts',
          ),
          NavigationDestination(
            icon: Icon(Icons.storefront_outlined),
            label: 'Pharmacies',
          ),
          NavigationDestination(
            icon: Icon(Icons.assignment_outlined),
            label: 'Requests',
          ),
          NavigationDestination(
            icon: Icon(Icons.forum_outlined),
            label: 'Chats',
          ),
        ],
      ),
    );
  }

  Widget _buildSection() => switch (_selectedIndex) {
    0 => _overview(),
    1 => _accounts(),
    2 => _pharmacies(),
    3 => _requests(),
    _ => _chats(),
  };

  Widget _overview() {
    final accounts = ApiService.instance.getDemoAccounts();
    final pharmacies = ApiService.instance.getDemoPharmacies();
    final requests = ApiService.instance.getPharmacyRequestsSync();
    final chats = ApiService.instance.getDemoConversations();
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        Text(
          'Welcome, ${ApiService.instance.currentUser?['FullName'] ?? 'Administrator'}',
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 6),
        const Text(
          'Manage users, pharmacy owners, medicine requests, and conversations.',
          style: TextStyle(color: AppColors.textSecondary),
        ),
        const SizedBox(height: 18),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            _MetricCard(
              label: 'Accounts',
              value: '${accounts.length}',
              icon: Icons.people_outline,
            ),
            _MetricCard(
              label: 'Pharmacies',
              value: '${pharmacies.length}',
              icon: Icons.storefront_outlined,
            ),
            _MetricCard(
              label: 'Open requests',
              value: '${requests.length}',
              icon: Icons.assignment_outlined,
            ),
            _MetricCard(
              label: 'Chats',
              value: '${chats.length}',
              icon: Icons.forum_outlined,
            ),
          ],
        ),
        const SizedBox(height: 18),
        const Card(
          child: ListTile(
            leading: Icon(
              Icons.admin_panel_settings_outlined,
              color: AppColors.primary,
            ),
            title: Text('Admin permissions'),
            subtitle: Text(
              'In this local demo, admins can manage roles, disable accounts, approve pharmacies, update requests, and review chats.',
            ),
          ),
        ),
      ],
    );
  }

  Widget _accounts() {
    final accounts = ApiService.instance.getDemoAccounts();
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: accounts.length,
      separatorBuilder: (_, _) => const SizedBox(height: 8),
      itemBuilder: (context, index) {
        final account = accounts[index];
        final email = account['Email']?.toString() ?? '';
        final role = UserRoles.normalize(account['Role']?.toString());
        return Card(
          color: AppColors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: const BorderSide(color: AppColors.border),
          ),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  account['FullName']?.toString() ?? 'Account',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(
                  email,
                  style: const TextStyle(color: AppColors.textSecondary),
                ),
                Row(
                  children: [
                    const Text('Role'),
                    const SizedBox(width: 12),
                    Expanded(
                      child: DropdownButton<String>(
                        value: role,
                        isExpanded: true,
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
                        onChanged: (value) {
                          if (value == null) return;
                          setState(
                            () => ApiService.instance.setDemoAccountRole(
                              email,
                              value,
                            ),
                          );
                        },
                      ),
                    ),
                    Switch(
                      value: account['Active'] != false,
                      onChanged: (active) => setState(
                        () => ApiService.instance.setDemoAccountActive(
                          email,
                          active,
                        ),
                      ),
                    ),
                  ],
                ),
                Text(account['Active'] == false ? 'Disabled' : 'Active'),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _pharmacies() {
    final pharmacies = ApiService.instance.getDemoPharmacies();
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: pharmacies.length,
      separatorBuilder: (_, _) => const SizedBox(height: 8),
      itemBuilder: (context, index) {
        final pharmacy = pharmacies[index];
        final name = pharmacy['name']?.toString() ?? 'Pharmacy';
        return Card(
          child: SwitchListTile(
            secondary: const Icon(
              Icons.local_pharmacy_outlined,
              color: AppColors.primary,
            ),
            title: Text(name),
            subtitle: Text(
              '${pharmacy['ownerEmail'] ?? ''}\n${pharmacy['phone'] ?? ''}',
            ),
            isThreeLine: true,
            value: pharmacy['approved'] == true,
            onChanged: (approved) => setState(
              () => ApiService.instance.setDemoPharmacyApproval(name, approved),
            ),
          ),
        );
      },
    );
  }

  Widget _requests() {
    final requests = ApiService.instance.getPharmacyRequestsSync(
      includeClosed: true,
    );
    return requests.isEmpty
        ? const Center(child: Text('No medicine requests yet.'))
        : ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: requests.length,
            separatorBuilder: (_, _) => const SizedBox(height: 8),
            itemBuilder: (context, index) {
              final request = requests[index];
              final status = request['status']?.toString() ?? 'pending';
              return Card(
                child: ListTile(
                  leading: const Icon(
                    Icons.medication_outlined,
                    color: AppColors.primary,
                  ),
                  title: Text(
                    request['medicineName']?.toString() ?? 'Medicine request',
                  ),
                  subtitle: Text(
                    'By ${(request['userId'] as Map?)?['FullName'] ?? 'MediFind user'} · ${status.toUpperCase()}',
                  ),
                  trailing: PopupMenuButton<String>(
                    tooltip: 'Update request',
                    onSelected: (value) => setState(
                      () => ApiService.instance.updateRequestStatusSync(
                        request['_id'].toString(),
                        value,
                      ),
                    ),
                    itemBuilder: (_) => const [
                      PopupMenuItem(value: 'pending', child: Text('Reopen')),
                      PopupMenuItem(
                        value: 'completed',
                        child: Text('Mark available'),
                      ),
                      PopupMenuItem(
                        value: 'rejected',
                        child: Text('Mark unavailable'),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
  }

  Widget _chats() {
    final conversations = ApiService.instance.getDemoConversations();
    return conversations.isEmpty
        ? const Center(child: Text('No user and pharmacy conversations yet.'))
        : ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: conversations.length,
            separatorBuilder: (_, _) => const SizedBox(height: 8),
            itemBuilder: (context, index) {
              final conversation = conversations[index];
              return Card(
                child: ListTile(
                  leading: const Icon(
                    Icons.forum_outlined,
                    color: AppColors.primary,
                  ),
                  title: Text(
                    '${conversation['userName']} ↔ ${conversation['pharmacyName']}',
                  ),
                  subtitle: Text(
                    conversation['medicine']?.toString() ?? 'Medicine',
                  ),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute<void>(
                      builder: (_) => ChatScreen(
                        conversationId: conversation['id'].toString(),
                      ),
                    ),
                  ).then((_) => setState(() {})),
                ),
              );
            },
          );
  }
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({
    required this.label,
    required this.value,
    required this.icon,
  });

  final String label;
  final String value;
  final IconData icon;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: 165,
    child: Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: AppColors.primary),
            const SizedBox(height: 8),
            Text(
              value,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            Text(label, style: const TextStyle(color: AppColors.textSecondary)),
          ],
        ),
      ),
    ),
  );
}

