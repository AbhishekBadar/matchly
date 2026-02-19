import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class SwipeActionButtons extends StatelessWidget {
  final VoidCallback? onDislike;
  final VoidCallback? onSuperLike;
  final VoidCallback? onLike;

  const SwipeActionButtons({
    super.key,
    this.onDislike,
    this.onSuperLike,
    this.onLike,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _ActionButton(
          icon: Icons.close,
          color: AppColors.error,
          size: 52,
          iconSize: 26,
          onTap: onDislike,
        ),
        const SizedBox(width: 20),
        _ActionButton(
          icon: Icons.chat_bubble_rounded,
          color: AppColors.primary,
          size: 64,
          iconSize: 28,
          isPrimary: true,
          onTap: onSuperLike,
        ),
        const SizedBox(width: 20),
        _ActionButton(
          icon: Icons.more_horiz,
          color: AppColors.grey,
          size: 52,
          iconSize: 26,
          onTap: onLike,
        ),
      ],
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final Color color;
  final double size;
  final double iconSize;
  final bool isPrimary;
  final VoidCallback? onTap;

  const _ActionButton({
    required this.icon,
    required this.color,
    required this.size,
    required this.iconSize,
    this.isPrimary = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: isPrimary ? AppColors.primary : Colors.white,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: isPrimary
                  ? AppColors.primary.withValues(alpha: 0.35)
                  : AppColors.cardShadow,
              blurRadius: isPrimary ? 16 : 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Icon(
          icon,
          color: isPrimary ? Colors.white : color,
          size: iconSize,
        ),
      ),
    );
  }
}
