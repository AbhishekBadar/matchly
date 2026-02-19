import 'package:flutter/material.dart';
import '../models/profile.dart';
import '../theme/app_theme.dart';
import '../widgets/story_circle.dart';
import '../widgets/filter_tabs.dart';
import '../widgets/profile_card.dart';
import '../widgets/action_buttons.dart';
import 'profile_detail_screen.dart';
import 'match_screen.dart';
import 'notifications_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedFilter = 0;
  int _currentProfileIndex = 0;

  void _nextProfile({bool matched = false}) {
    if (matched) {
      final current = DummyData.profiles[_currentProfileIndex];
      Navigator.of(context).push(
        PageRouteBuilder(
          pageBuilder: (_, __, _) => MatchScreen(profile: current),
          transitionsBuilder: (_, anim, __, child) =>
              FadeTransition(opacity: anim, child: child),
          transitionDuration: const Duration(milliseconds: 300),
        ),
      );
    }
    setState(() {
      _currentProfileIndex =
          (_currentProfileIndex + 1) % DummyData.profiles.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    final profile = DummyData.profiles[_currentProfileIndex];

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
              child: Row(
                children: [
                  const Icon(Icons.location_on, color: AppColors.primary, size: 18),
                  const SizedBox(width: 4),
                  Flexible(
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Flexible(
                          child: const Text(
                            'Chenango, New York',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: AppColors.black,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const Icon(Icons.keyboard_arrow_down, color: AppColors.black, size: 20),
                      ],
                    ),
                  ),
                  const Spacer(),
                  _HeaderIcon(Icons.chat_bubble_outline_rounded, onTap: () {}),
                  const SizedBox(width: 12),
                  _HeaderIcon(Icons.notifications_none_rounded, onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const NotificationsScreen()),
                    );
                  }, hasBadge: true),
                ],
              ),
            ),
            const SizedBox(height: 16),
            // Stories
            SizedBox(
              height: 90,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                children: [
                  const AddStoryButton(),
                  ...DummyData.stories.map((p) => StoryCircle(profile: p)),
                ],
              ),
            ),
            const SizedBox(height: 12),
            // Filter tabs
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: FilterTabs(
                selectedIndex: _selectedFilter,
                onChanged: (i) => setState(() => _selectedFilter = i),
              ),
            ),
            const SizedBox(height: 12),
            // Profile card
            Expanded(
              child: ProfileCard(
                profile: profile,
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => ProfileDetailScreen(profile: profile),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 16),
            // Action buttons
            SwipeActionButtons(
              onDislike: () => _nextProfile(),
              onSuperLike: () => _nextProfile(matched: true),
              onLike: () {},
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

class _HeaderIcon extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final bool hasBadge;

  const _HeaderIcon(this.icon, {required this.onTap, this.hasBadge = false});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.lightGrey),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, size: 20, color: AppColors.black),
          ),
          if (hasBadge)
            Positioned(
              top: 6,
              right: 6,
              child: Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: AppColors.error,
                  shape: BoxShape.circle,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
