import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/user_roles.dart';
import '../../core/services/api_service.dart';
import 'chat_screen.dart';

class ChatInboxScreen extends StatelessWidget {
  const ChatInboxScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final conversations = ApiService.instance.getDemoConversations();
    final role = UserRoles.normalize(
      ApiService.instance.currentUser?['Role']?.toString(),
    );
    return Scaffold(
      appBar: AppBar(title: const Text('Medicine chats')),
      body: conversations.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(28),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.forum_outlined,
                      size: 54,
                      color: AppColors.primary,
                    ),
                    const SizedBox(height: 14),
                    const Text(
                      'No chats yet',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      role == UserRoles.pharmacy
                          ? 'When a user asks your pharmacy about a medicine, the conversation appears here.'
                          : 'Open a pharmacy card and tap Chat to ask about a medicine.',
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: AppColors.textSecondary),
                    ),
                  ],
                ),
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: conversations.length,
              separatorBuilder: (_, _) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                final conversation = conversations[index];
                final messages =
                    conversation['messages'] as List<dynamic>? ?? [];
                final latest = messages.isEmpty
                    ? 'Start the conversation'
                    : (messages.last as Map)['text']?.toString() ?? '';
                final isPharmacy = role == UserRoles.pharmacy;
                return Card(
                  color: AppColors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                    side: const BorderSide(color: AppColors.border),
                  ),
                  child: ListTile(
                    leading: const CircleAvatar(
                      backgroundColor: AppColors.background,
                      child: Icon(
                        Icons.local_pharmacy_outlined,
                        color: AppColors.primary,
                      ),
                    ),
                    title: Text(
                      isPharmacy
                          ? conversation['userName']?.toString() ??
                                'MediFind user'
                          : conversation['pharmacyName']?.toString() ??
                                'Pharmacy',
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    subtitle: Text(
                      '${conversation['medicine'] ?? 'Medicine'} · $latest',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute<void>(
                        builder: (_) => ChatScreen(
                          conversationId: conversation['id'].toString(),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}

