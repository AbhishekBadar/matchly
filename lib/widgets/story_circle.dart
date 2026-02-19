import 'package:flutter/material.dart';
import '../models/profile.dart';
import '../theme/app_theme.dart';

class StoryCircle extends StatelessWidget {
  final Profile profile;
  final bool isAddButton;

  const StoryCircle({
    super.key,
    required this.profile,
    this.isAddButton = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Column(
        children: [
          Stack(
            children: [
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: profile.isLive
                      ? const LinearGradient(
                          colors: [Color(0xFFFF4D7D), Color(0xFFFF8A5C)],
                        )
                      : null,
                  border: profile.isLive
                      ? null
                      : Border.all(color: AppColors.primary.withValues(alpha: 0.3), width: 2),
                ),
                padding: const EdgeInsets.all(3),
                child: CircleAvatar(
                  backgroundImage: NetworkImage(profile.imageUrl),
                ),
              ),
              if (profile.isLive)
                Positioned(
                  bottom: 0,
                  left: 10,
                  right: 10,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: AppColors.error,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text(
                      'Live',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 9,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            profile.name.split(' ').first,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: AppColors.black,
            ),
          ),
        ],
      ),
    );
  }
}

class AddStoryButton extends StatelessWidget {
  const AddStoryButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Column(
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.primary.withValues(alpha: 0.1),
              border: Border.all(color: AppColors.primary, width: 2),
            ),
            child: const Icon(Icons.add, color: AppColors.primary, size: 28),
          ),
          const SizedBox(height: 6),
          const Text(
            'You',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: AppColors.black,
            ),
          ),
        ],
      ),
    );
  }
}
