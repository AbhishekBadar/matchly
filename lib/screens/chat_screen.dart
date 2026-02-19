import 'package:flutter/material.dart';
import '../models/profile.dart';
import '../theme/app_theme.dart';
import 'chat_conversation_screen.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
              child: Row(
                children: [
                  const Text(
                    'Messages',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                      color: AppColors.black,
                    ),
                  ),
                  const Spacer(),
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      border: Border.all(color: AppColors.lightGrey),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child:
                        const Icon(Icons.search, size: 20, color: AppColors.black),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            // Online stories row
            SizedBox(
              height: 80,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: DummyData.profiles.length,
                itemBuilder: (_, i) {
                  final p = DummyData.profiles[i];
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: Column(
                      children: [
                        Stack(
                          children: [
                            CircleAvatar(
                              radius: 28,
                              backgroundImage: NetworkImage(p.imageUrl),
                            ),
                            Positioned(
                              bottom: 0,
                              right: 0,
                              child: Container(
                                width: 14,
                                height: 14,
                                decoration: BoxDecoration(
                                  color: AppColors.success,
                                  shape: BoxShape.circle,
                                  border:
                                      Border.all(color: Colors.white, width: 2),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(
                          p.name.split(' ').first,
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 8),
            const Divider(height: 1, color: AppColors.lightGrey),
            // Chat list
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.only(top: 8),
                itemCount: _chats.length,
                itemBuilder: (_, i) => _ChatTile(chat: _chats[i]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ChatData {
  final String name;
  final String imageUrl;
  final String lastMessage;
  final String time;
  final int unread;

  const _ChatData({
    required this.name,
    required this.imageUrl,
    required this.lastMessage,
    required this.time,
    this.unread = 0,
  });
}

const _chats = [
  _ChatData(
    name: 'Grace Natalie',
    imageUrl:
        'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=200',
    lastMessage: 'Hey! How are you doing? 😊',
    time: '2m ago',
    unread: 2,
  ),
  _ChatData(
    name: 'Monica Lakin',
    imageUrl:
        'https://images.unsplash.com/photo-1529626455594-4ff0802cfb7e?w=200',
    lastMessage: 'That sounds amazing! Let\'s do it.',
    time: '15m ago',
    unread: 1,
  ),
  _ChatData(
    name: 'Sophie Chen',
    imageUrl:
        'https://images.unsplash.com/photo-1517841905240-472988babdf9?w=200',
    lastMessage: 'Sent you the location 📍',
    time: '1h ago',
  ),
  _ChatData(
    name: 'Ainun Priya',
    imageUrl:
        'https://images.unsplash.com/photo-1524504388940-b1c1722653e1?w=200',
    lastMessage: 'See you tomorrow!',
    time: '3h ago',
  ),
  _ChatData(
    name: 'Jennie O\'Kon',
    imageUrl:
        'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=200',
    lastMessage: 'Thanks for the great evening 🌙',
    time: 'Yesterday',
  ),
];

class _ChatTile extends StatelessWidget {
  final _ChatData chat;
  const _ChatTile({required this.chat});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => ChatConversationScreen(
              profile: Profile(
                name: chat.name,
                age: 24,
                imageUrl: chat.imageUrl,
                location: '',
              ),
            ),
          ),
        );
      },
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
      leading: CircleAvatar(
        radius: 28,
        backgroundImage: NetworkImage(chat.imageUrl),
      ),
      title: Text(
        chat.name,
        style: const TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: 15,
          color: AppColors.black,
        ),
      ),
      subtitle: Text(
        chat.lastMessage,
        style: const TextStyle(
          color: AppColors.grey,
          fontSize: 13,
        ),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      trailing: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            chat.time,
            style: TextStyle(
              fontSize: 11,
              color: chat.unread > 0 ? AppColors.primary : AppColors.grey,
              fontWeight:
                  chat.unread > 0 ? FontWeight.w600 : FontWeight.normal,
            ),
          ),
          if (chat.unread > 0) ...[
            const SizedBox(height: 4),
            Container(
              width: 20,
              height: 20,
              decoration: const BoxDecoration(
                color: AppColors.primary,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  '${chat.unread}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
