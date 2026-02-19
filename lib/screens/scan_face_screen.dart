import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class ScanFaceScreen extends StatefulWidget {
  const ScanFaceScreen({super.key});

  @override
  State<ScanFaceScreen> createState() => _ScanFaceScreenState();
}

class _ScanFaceScreenState extends State<ScanFaceScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat(reverse: true);
    _pulseAnimation = Tween<double>(begin: 0.95, end: 1.05).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.1),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.arrow_back,
                          color: Colors.white, size: 20),
                    ),
                  ),
                  const SizedBox(width: 16),
                  const Text(
                    'Scan Face',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
            const Spacer(),
            // Face scan area
            AnimatedBuilder(
              animation: _pulseAnimation,
              builder: (context, child) {
                return Transform.scale(
                  scale: _pulseAnimation.value,
                  child: child,
                );
              },
              child: SizedBox(
                width: 280,
                height: 340,
                child: Stack(
                  children: [
                    // Simulated face placeholder
                    Center(
                      child: Container(
                        width: 240,
                        height: 300,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(120),
                          image: const DecorationImage(
                            image: NetworkImage(
                              'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=400',
                            ),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                    // Corner brackets
                    // Top-left
                    Positioned(
                      top: 0,
                      left: 0,
                      child: _CornerBracket(
                        alignment: _CornerAlignment.topLeft,
                      ),
                    ),
                    // Top-right
                    Positioned(
                      top: 0,
                      right: 0,
                      child: _CornerBracket(
                        alignment: _CornerAlignment.topRight,
                      ),
                    ),
                    // Bottom-left
                    Positioned(
                      bottom: 0,
                      left: 0,
                      child: _CornerBracket(
                        alignment: _CornerAlignment.bottomLeft,
                      ),
                    ),
                    // Bottom-right
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: _CornerBracket(
                        alignment: _CornerAlignment.bottomRight,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 32),
            // Scanning text
            const Text(
              'Scanning...',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Please hold your face inside the frame',
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.6),
                fontSize: 14,
              ),
            ),
            const Spacer(),
            // Progress dots
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(3, (i) {
                return Container(
                  width: i == 1 ? 24 : 8,
                  height: 8,
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  decoration: BoxDecoration(
                    color: i == 1
                        ? AppColors.primary
                        : Colors.white.withValues(alpha: 0.3),
                    borderRadius: BorderRadius.circular(4),
                  ),
                );
              }),
            ),
            const SizedBox(height: 24),
            // Continue button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: SizedBox(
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
                  child: const Text(
                    'Continue',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}

enum _CornerAlignment { topLeft, topRight, bottomLeft, bottomRight }

class _CornerBracket extends StatelessWidget {
  final _CornerAlignment alignment;
  const _CornerBracket({required this.alignment});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: const Size(50, 50),
      painter: _CornerPainter(alignment),
    );
  }
}

class _CornerPainter extends CustomPainter {
  final _CornerAlignment alignment;
  _CornerPainter(this.alignment);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    const len = 30.0;

    switch (alignment) {
      case _CornerAlignment.topLeft:
        canvas.drawLine(const Offset(0, len), Offset.zero, paint);
        canvas.drawLine(Offset.zero, const Offset(len, 0), paint);
      case _CornerAlignment.topRight:
        canvas.drawLine(Offset(size.width - len, 0),
            Offset(size.width, 0), paint);
        canvas.drawLine(
            Offset(size.width, 0), Offset(size.width, len), paint);
      case _CornerAlignment.bottomLeft:
        canvas.drawLine(
            Offset(0, size.height - len), Offset(0, size.height), paint);
        canvas.drawLine(
            Offset(0, size.height), Offset(len, size.height), paint);
      case _CornerAlignment.bottomRight:
        canvas.drawLine(Offset(size.width, size.height - len),
            Offset(size.width, size.height), paint);
        canvas.drawLine(Offset(size.width - len, size.height),
            Offset(size.width, size.height), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
