import 'package:flutter/material.dart';
import '../models/profile.dart';
import '../theme/app_theme.dart';

class MatchScreen extends StatelessWidget {
  final Profile profile;

  const MatchScreen({super.key, required this.profile});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(flex: 2),
              // Hearts decoration
              Stack(
                alignment: Alignment.center,
                children: [
                  // Scattered hearts
                  for (final offset in _heartPositions)
                    Transform.translate(
                      offset: offset,
                      child: Icon(
                        Icons.favorite,
                        color: AppColors.pink.withValues(alpha: 0.15),
                        size: 24,
                      ),
                    ),
                  const Text(
                    'You Matched!!!',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.w800,
                      color: AppColors.black,
                      letterSpacing: -0.5,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 40),
              // Overlapping avatars
              SizedBox(
                height: 140,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // Left avatar (you)
                    Positioned(
                      left: 60,
                      child: _MatchAvatar(
                        imageUrl:
                            'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=300',
                      ),
                    ),
                    // Right avatar (match)
                    Positioned(
                      right: 60,
                      child: _MatchAvatar(imageUrl: profile.imageUrl),
                    ),
                    // Heart badge
                    Positioned(
                      bottom: 10,
                      child: Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: AppColors.pink,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.pink.withValues(alpha: 0.4),
                              blurRadius: 12,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: const Icon(Icons.favorite,
                            color: Colors.white, size: 22),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Text(
                '${profile.name}, ${profile.age}',
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: AppColors.black,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'You and Ainun are a match!',
                style: TextStyle(
                  fontSize: 14,
                  color: AppColors.grey,
                ),
              ),
              const Spacer(flex: 2),
              // Say Hello button
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    elevation: 0,
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Say Hello',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(width: 8),
                      Text('👋', style: TextStyle(fontSize: 18)),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text(
                  'Not Now, I\'ll Talk Later',
                  style: TextStyle(
                    color: AppColors.grey,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }

  static const _heartPositions = [
    Offset(-120, -30),
    Offset(130, -25),
    Offset(-80, 25),
    Offset(100, 30),
    Offset(-140, 5),
    Offset(150, 0),
    Offset(-50, -35),
    Offset(60, -30),
  ];
}

class _MatchAvatar extends StatelessWidget {
  final String imageUrl;
  const _MatchAvatar({required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 120,
      height: 120,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 4),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipOval(
        child: Image.network(imageUrl, fit: BoxFit.cover),
      ),
    );
  }
}
