import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_colors.dart';
import '../../core/services/api_service.dart';
import '../chat/chat_screen.dart';

class PharmacyDirectoryScreen extends StatelessWidget {
  const PharmacyDirectoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final pharmacies = ApiService.instance
        .getDemoPharmacies()
        .where((pharmacy) => pharmacy['approved'] == true)
        .toList();
    return Scaffold(
      appBar: AppBar(title: const Text('Nearby pharmacies')),
      body: pharmacies.isEmpty
          ? const Center(child: Text('No pharmacies are available right now.'))
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: pharmacies.length,
              separatorBuilder: (_, _) => const SizedBox(height: 10),
              itemBuilder: (context, index) {
                final pharmacy = pharmacies[index];
                final name = pharmacy['name']?.toString() ?? 'Pharmacy';
                return Card(
                  color: AppColors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                    side: const BorderSide(color: AppColors.border),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8),
                    child: ListTile(
                      leading: const CircleAvatar(
                        backgroundColor: AppColors.background,
                        child: Icon(
                          Icons.local_pharmacy_outlined,
                          color: AppColors.primary,
                        ),
                      ),
                      title: Text(
                        name,
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                      subtitle: Text(
                        '${pharmacy['phone'] ?? 'Contact pharmacy'}\n${pharmacy['online'] == true ? 'Online now' : 'Currently offline'}',
                      ),
                      isThreeLine: true,
                      trailing: FilledButton.tonalIcon(
                        onPressed: () {
                          final id = ApiService.instance.startDemoConversation(
                            pharmacyName: name,
                            medicine: 'Medicine availability',
                          );
                          Navigator.push(
                            context,
                            MaterialPageRoute<void>(
                              builder: (_) => ChatScreen(conversationId: id),
                            ),
                          );
                        },
                        icon: const Icon(Icons.chat_bubble_outline),
                        label: const Text('Chat'),
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}

