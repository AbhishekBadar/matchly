import 'package:flutter/material.dart';
import '../models/profile.dart';
import '../theme/app_theme.dart';

class DatingListScreen extends StatefulWidget {
  const DatingListScreen({super.key});

  @override
  State<DatingListScreen> createState() => _DatingListScreenState();
}

class _DatingListScreenState extends State<DatingListScreen> {
  int _selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: const Icon(Icons.arrow_back, color: AppColors.black),
                  ),
                  const SizedBox(width: 16),
                  const Text(
                    'Dating List',
                    style: TextStyle(
                      fontSize: 20,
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
                    child: const Icon(Icons.qr_code_scanner,
                        size: 20, color: AppColors.black),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            // Tabs
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  _Tab(
                    label: 'Upcoming',
                    selected: _selectedTab == 0,
                    onTap: () => setState(() => _selectedTab = 0),
                  ),
                  const SizedBox(width: 24),
                  _Tab(
                    label: 'History',
                    selected: _selectedTab == 1,
                    onTap: () => setState(() => _selectedTab = 1),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            // List
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                itemCount: _datingEntries.length,
                itemBuilder: (_, i) => _DatingListItem(entry: _datingEntries[i]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Tab extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _Tab(
      {required this.label, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: selected ? AppColors.black : AppColors.grey,
            ),
          ),
          const SizedBox(height: 6),
          Container(
            width: 24,
            height: 3,
            decoration: BoxDecoration(
              color: selected ? AppColors.primary : Colors.transparent,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        ],
      ),
    );
  }
}

class _DatingEntry {
  final Profile profile;
  final String address;
  final String date;
  final bool remindMe;

  const _DatingEntry({
    required this.profile,
    required this.address,
    required this.date,
    this.remindMe = false,
  });
}

final _datingEntries = [
  _DatingEntry(
    profile: DummyData.profiles[0],
    address: '11620 Carmel Mountain Rd, San...',
    date: 'Feb 20, 2026 • 7:00 PM',
    remindMe: true,
  ),
  _DatingEntry(
    profile: DummyData.profiles[1],
    address: '11 Fulton St, New York, NY',
    date: 'Feb 22, 2026 • 6:30 PM',
    remindMe: true,
  ),
  _DatingEntry(
    profile: DummyData.profiles[2],
    address: '450 Park Ave, San Diego, CA',
    date: 'Feb 25, 2026 • 8:00 PM',
  ),
  _DatingEntry(
    profile: DummyData.profiles[3],
    address: '88 Queens Blvd, New York',
    date: 'Mar 1, 2026 • 5:00 PM',
  ),
];

class _DatingListItem extends StatefulWidget {
  final _DatingEntry entry;
  const _DatingListItem({required this.entry});

  @override
  State<_DatingListItem> createState() => _DatingListItemState();
}

class _DatingListItemState extends State<_DatingListItem> {
  late bool _remind;

  @override
  void initState() {
    super.initState();
    _remind = widget.entry.remindMe;
  }

  @override
  Widget build(BuildContext context) {
    final profile = widget.entry.profile;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 12,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          // Profile row
          Row(
            children: [
              CircleAvatar(
                radius: 26,
                backgroundImage: NetworkImage(profile.imageUrl),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${profile.name}, ${profile.age}',
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: AppColors.black,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      widget.entry.date,
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.grey,
                      ),
                    ),
                  ],
                ),
              ),
              // Remind toggle
              Column(
                children: [
                  const Text(
                    'Remind me',
                    style: TextStyle(fontSize: 11, color: AppColors.grey),
                  ),
                  const SizedBox(height: 4),
                  SizedBox(
                    height: 24,
                    child: Switch(
                      value: _remind,
                      onChanged: (v) => setState(() => _remind = v),
                      activeTrackColor: AppColors.primary,
                      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 14),
          const Divider(height: 1, color: AppColors.lightGrey),
          const SizedBox(height: 14),
          // Location + actions row
          Row(
            children: [
              const Icon(Icons.location_on,
                  color: AppColors.primary, size: 16),
              const SizedBox(width: 6),
              const Text(
                'Location',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: AppColors.primary,
                ),
              ),
              const Spacer(),
              Flexible(
                child: Text(
                  widget.entry.address,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 11,
                    color: AppColors.grey,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          // Action buttons
          Row(
            children: [
              Expanded(
                child: _ActionChip(
                  icon: Icons.mail_outline,
                  label: 'Message',
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _ActionChip(
                  icon: Icons.phone_outlined,
                  label: 'Call',
                  color: AppColors.success,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ActionChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;

  const _ActionChip({
    required this.icon,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color, size: 18),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              color: color,
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
