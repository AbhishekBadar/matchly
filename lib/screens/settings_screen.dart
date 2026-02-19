import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _pushNotifications = true;
  bool _emailNotifications = false;
  bool _matchNotifications = true;
  bool _messageNotifications = true;
  bool _likeNotifications = true;
  bool _showOnlineStatus = true;
  bool _showDistance = true;
  bool _showAge = false;
  bool _readReceipts = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Settings'),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        children: [
          const SizedBox(height: 12),
          // Notification settings
          const _SectionHeader('Notifications'),
          const SizedBox(height: 8),
          _SettingsCard(children: [
            _ToggleItem(
              icon: Icons.notifications_active_outlined,
              label: 'Push Notifications',
              value: _pushNotifications,
              onChanged: (v) => setState(() => _pushNotifications = v),
            ),
            const _ItemDivider(),
            _ToggleItem(
              icon: Icons.email_outlined,
              label: 'Email Notifications',
              value: _emailNotifications,
              onChanged: (v) => setState(() => _emailNotifications = v),
            ),
            const _ItemDivider(),
            _ToggleItem(
              icon: Icons.favorite_border,
              label: 'New Matches',
              value: _matchNotifications,
              onChanged: (v) => setState(() => _matchNotifications = v),
            ),
            const _ItemDivider(),
            _ToggleItem(
              icon: Icons.chat_bubble_outline,
              label: 'Messages',
              value: _messageNotifications,
              onChanged: (v) => setState(() => _messageNotifications = v),
            ),
            const _ItemDivider(),
            _ToggleItem(
              icon: Icons.thumb_up_outlined,
              label: 'Likes',
              value: _likeNotifications,
              onChanged: (v) => setState(() => _likeNotifications = v),
            ),
          ]),
          const SizedBox(height: 24),
          // Privacy settings
          const _SectionHeader('Privacy'),
          const SizedBox(height: 8),
          _SettingsCard(children: [
            _ToggleItem(
              icon: Icons.circle,
              label: 'Show Online Status',
              value: _showOnlineStatus,
              onChanged: (v) => setState(() => _showOnlineStatus = v),
            ),
            const _ItemDivider(),
            _ToggleItem(
              icon: Icons.location_on_outlined,
              label: 'Show Distance',
              value: _showDistance,
              onChanged: (v) => setState(() => _showDistance = v),
            ),
            const _ItemDivider(),
            _ToggleItem(
              icon: Icons.cake_outlined,
              label: 'Show Age',
              value: _showAge,
              onChanged: (v) => setState(() => _showAge = v),
            ),
            const _ItemDivider(),
            _ToggleItem(
              icon: Icons.done_all,
              label: 'Read Receipts',
              value: _readReceipts,
              onChanged: (v) => setState(() => _readReceipts = v),
            ),
          ]),
          const SizedBox(height: 24),
          // Account actions
          const _SectionHeader('Account'),
          const SizedBox(height: 8),
          _SettingsCard(children: [
            _NavigationItem(
              icon: Icons.lock_outline,
              label: 'Change Password',
            ),
            const _ItemDivider(),
            _NavigationItem(
              icon: Icons.phone_outlined,
              label: 'Phone Number',
              trailing: '+1 *** *** 4567',
            ),
            const _ItemDivider(),
            _NavigationItem(
              icon: Icons.email_outlined,
              label: 'Email',
              trailing: 'a***@gmail.com',
            ),
            const _ItemDivider(),
            _NavigationItem(
              icon: Icons.link,
              label: 'Linked Accounts',
            ),
          ]),
          const SizedBox(height: 24),
          // Data & Storage
          const _SectionHeader('Data & Storage'),
          const SizedBox(height: 8),
          _SettingsCard(children: [
            _NavigationItem(
              icon: Icons.storage_outlined,
              label: 'Storage Usage',
              trailing: '24.3 MB',
            ),
            const _ItemDivider(),
            _NavigationItem(
              icon: Icons.delete_outline,
              label: 'Clear Cache',
            ),
            const _ItemDivider(),
            _NavigationItem(
              icon: Icons.download_outlined,
              label: 'Download My Data',
            ),
          ]),
          const SizedBox(height: 24),
          // Danger zone
          _SettingsCard(children: [
            _DangerItem(
              icon: Icons.pause_circle_outline,
              label: 'Pause Account',
              color: const Color(0xFFFF9800),
            ),
            const _ItemDivider(),
            _DangerItem(
              icon: Icons.delete_forever_outlined,
              label: 'Delete Account',
              color: AppColors.error,
            ),
          ]),
          const SizedBox(height: 24),
          // Version
          Center(
            child: Text(
              'Matchly v1.0.0',
              style: TextStyle(
                fontSize: 12,
                color: AppColors.grey.withValues(alpha: 0.6),
              ),
            ),
          ),
          const SizedBox(height: 32),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String text;
  const _SectionHeader(this.text);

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

class _SettingsCard extends StatelessWidget {
  final List<Widget> children;
  const _SettingsCard({required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.secondary,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(children: children),
    );
  }
}

class _ItemDivider extends StatelessWidget {
  const _ItemDivider();

  @override
  Widget build(BuildContext context) {
    return const Divider(height: 1, indent: 52, color: AppColors.lightGrey);
  }
}

class _ToggleItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;

  const _ToggleItem({
    required this.icon,
    required this.label,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        children: [
          Icon(icon, color: AppColors.primary, size: 20),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: AppColors.black,
              ),
            ),
          ),
          SizedBox(
            height: 24,
            child: Switch(
              value: value,
              onChanged: onChanged,
              activeTrackColor: AppColors.primary,
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
          ),
        ],
      ),
    );
  }
}

class _NavigationItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String? trailing;

  const _NavigationItem({
    required this.icon,
    required this.label,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          Icon(icon, color: AppColors.primary, size: 20),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: AppColors.black,
              ),
            ),
          ),
          if (trailing != null)
            Text(
              trailing!,
              style: const TextStyle(
                fontSize: 13,
                color: AppColors.grey,
              ),
            ),
          const SizedBox(width: 4),
          const Icon(Icons.chevron_right, color: AppColors.grey, size: 20),
        ],
      ),
    );
  }
}

class _DangerItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;

  const _DangerItem({
    required this.icon,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              label,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: color,
              ),
            ),
          ),
          Icon(Icons.chevron_right, color: color.withValues(alpha: 0.5), size: 20),
        ],
      ),
    );
  }
}
