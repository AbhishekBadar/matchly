import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Notifications'),
        actions: [
          TextButton(
            onPressed: () {},
            child: const Text(
              'Mark all read',
              style: TextStyle(
                color: AppColors.primary,
                fontWeight: FontWeight.w600,
                fontSize: 13,
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Filter chips
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
            child: Row(
              children: [
                _FilterChip(label: 'All', selected: true),
                const SizedBox(width: 8),
                _FilterChip(label: 'Likes', icon: Icons.favorite, count: 12),
                const SizedBox(width: 8),
                _FilterChip(label: 'Matches', icon: Icons.people),
                const SizedBox(width: 8),
                _FilterChip(label: 'Messages', icon: Icons.chat_bubble),
              ],
            ),
          ),
          // Today section
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              children: [
                const _DateHeader('Today'),
                const SizedBox(height: 8),
                _NotifTile(
                  avatar:
                      'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=200',
                  title: 'Grace Natalie liked your profile',
                  subtitle: 'Just now',
                  type: _NotifType.like,
                  isUnread: true,
                ),
                _NotifTile(
                  avatar:
                      'https://images.unsplash.com/photo-1529626455594-4ff0802cfb7e?w=200',
                  title: 'You matched with Monica Lakin!',
                  subtitle: '15 minutes ago',
                  type: _NotifType.match,
                  isUnread: true,
                ),
                _NotifTile(
                  avatar:
                      'https://images.unsplash.com/photo-1517841905240-472988babdf9?w=200',
                  title: 'Sophie Chen sent you a message',
                  subtitle: '1 hour ago',
                  type: _NotifType.message,
                  isUnread: true,
                ),
                _NotifTile(
                  avatar:
                      'https://images.unsplash.com/photo-1524504388940-b1c1722653e1?w=200',
                  title: 'Ainun Priya viewed your profile',
                  subtitle: '2 hours ago',
                  type: _NotifType.view,
                ),
                const SizedBox(height: 20),
                const _DateHeader('Yesterday'),
                const SizedBox(height: 8),
                _NotifTile(
                  avatar:
                      'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=200',
                  title: 'Jennie O\'Kon liked your photo',
                  subtitle: 'Yesterday at 8:30 PM',
                  type: _NotifType.like,
                ),
                _NotifTile(
                  avatar:
                      'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=200',
                  title: 'Veloura is now live nearby!',
                  subtitle: 'Yesterday at 6:15 PM',
                  type: _NotifType.live,
                ),
                _NotifTile(
                  avatar:
                      'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?w=200',
                  title: 'Your profile got 28 new views',
                  subtitle: 'Yesterday at 2:00 PM',
                  type: _NotifType.view,
                ),
                const SizedBox(height: 20),
                const _DateHeader('This Week'),
                const SizedBox(height: 8),
                _NotifTile(
                  avatar:
                      'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=200',
                  title: 'Complete your profile to get more matches',
                  subtitle: '3 days ago',
                  type: _NotifType.system,
                ),
                _NotifTile(
                  avatar:
                      'https://images.unsplash.com/photo-1531746020798-e6953c6e8e04?w=200',
                  title: 'Vixora super liked you!',
                  subtitle: '4 days ago',
                  type: _NotifType.superLike,
                ),
                const SizedBox(height: 32),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final IconData? icon;
  final int? count;
  final bool selected;

  const _FilterChip({
    required this.label,
    this.icon,
    this.count,
    this.selected = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: selected ? AppColors.primary : Colors.transparent,
        borderRadius: BorderRadius.circular(20),
        border: selected ? null : Border.all(color: AppColors.lightGrey),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 14,
                color: selected ? Colors.white : AppColors.grey),
            const SizedBox(width: 4),
          ],
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: selected ? Colors.white : AppColors.grey,
            ),
          ),
          if (count != null) ...[
            const SizedBox(width: 4),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
              decoration: BoxDecoration(
                color: selected
                    ? Colors.white.withValues(alpha: 0.25)
                    : AppColors.error,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                '$count',
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  color: selected ? Colors.white : Colors.white,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _DateHeader extends StatelessWidget {
  final String text;
  const _DateHeader(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w700,
        color: AppColors.grey,
      ),
    );
  }
}

enum _NotifType { like, match, message, view, live, superLike, system }

class _NotifTile extends StatelessWidget {
  final String avatar;
  final String title;
  final String subtitle;
  final _NotifType type;
  final bool isUnread;

  const _NotifTile({
    required this.avatar,
    required this.title,
    required this.subtitle,
    required this.type,
    this.isUnread = false,
  });

  IconData get _typeIcon => switch (type) {
        _NotifType.like => Icons.favorite,
        _NotifType.match => Icons.people,
        _NotifType.message => Icons.chat_bubble,
        _NotifType.view => Icons.visibility,
        _NotifType.live => Icons.videocam,
        _NotifType.superLike => Icons.star,
        _NotifType.system => Icons.info_outline,
      };

  Color get _typeColor => switch (type) {
        _NotifType.like => AppColors.pink,
        _NotifType.match => AppColors.primary,
        _NotifType.message => AppColors.primary,
        _NotifType.view => AppColors.grey,
        _NotifType.live => AppColors.error,
        _NotifType.superLike => const Color(0xFFFFB800),
        _NotifType.system => AppColors.grey,
      };

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 4),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: isUnread
            ? AppColors.primary.withValues(alpha: 0.04)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          // Avatar with type badge
          Stack(
            children: [
              CircleAvatar(
                radius: 24,
                backgroundImage: NetworkImage(avatar),
              ),
              Positioned(
                bottom: -1,
                right: -1,
                child: Container(
                  width: 20,
                  height: 20,
                  decoration: BoxDecoration(
                    color: _typeColor,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                  child: Icon(_typeIcon, size: 10, color: Colors.white),
                ),
              ),
            ],
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight:
                        isUnread ? FontWeight.w700 : FontWeight.w500,
                    color: AppColors.black,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.grey,
                  ),
                ),
              ],
            ),
          ),
          if (isUnread)
            Container(
              width: 8,
              height: 8,
              decoration: const BoxDecoration(
                color: AppColors.primary,
                shape: BoxShape.circle,
              ),
            ),
        ],
      ),
    );
  }
}
