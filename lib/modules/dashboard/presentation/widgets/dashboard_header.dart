import 'package:flutter/material.dart';
import 'package:lunelle/core/theme/app_colors.dart';
import 'package:lunelle/core/theme/app_typography.dart';

class DashboardHeader extends StatelessWidget {
  const DashboardHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = context.textTheme;

    return LayoutBuilder(
      builder: (context, constraints) {
        return SizedBox(
          width: constraints.maxWidth,
          child: Stack(
            children: [
              Padding(
                padding: const EdgeInsets.only(right: 52),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const AvatarPortrait(),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          FittedBox(
                            fit: BoxFit.scaleDown,
                            alignment: Alignment.centerLeft,
                            child: Text(
                              'Good morning,',
                              style: textTheme.cardTitle.copyWith(
                                color: AppColors.textMedium,
                              ),
                            ),
                          ),
                          const SizedBox(height: 3),
                          FittedBox(
                            fit: BoxFit.scaleDown,
                            alignment: Alignment.centerLeft,
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  'Aisha',
                                  style: textTheme.greeting.copyWith(
                                    color: AppColors.primary,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                const Icon(Icons.favorite_border_rounded, color: AppColors.rose, size: 28),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const Positioned(right: 0, top: 4, child: NotificationButton()),
            ],
          ),
        );
      },
    );
  }
}

class AvatarPortrait extends StatelessWidget {
  const AvatarPortrait({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 58,
      height: 58,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 2),
        boxShadow: [BoxShadow(color: AppColors.textHigh.withValues(alpha: 0.08), blurRadius: 18, offset: const Offset(0, 10))],
      ),
      child: ClipOval(child: CustomPaint(painter: const AvatarPainter())),
    );
  }
}

class AvatarPainter extends CustomPainter {
  const AvatarPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final bg = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Color(0xFFFFEEE4), Color(0xFFF8D7C8)],
      ).createShader(Offset.zero & size);
    canvas.drawCircle(center, size.width / 2, bg);

    final hair = Paint()..color = const Color(0xFF4A2B22);
    final hairLight = Paint()..color = const Color(0xFF754231);
    final skin = Paint()..color = const Color(0xFFE8A488);
    final blush = Paint()..color = const Color(0xFFF6B6AA);
    final shirt = Paint()..color = const Color(0xFFFFF9F0);

    canvas.drawOval(
      Rect.fromCenter(center: Offset(size.width * 0.48, size.height * 0.41), width: size.width * 0.67, height: size.height * 0.83),
      hair,
    );
    canvas.drawOval(
      Rect.fromCenter(center: Offset(size.width * 0.35, size.height * 0.48), width: size.width * 0.24, height: size.height * 0.62),
      hairLight,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: Offset(size.width * 0.5, size.height * 0.97), width: size.width * 0.65, height: size.height * 0.58),
        const Radius.circular(24),
      ),
      shirt,
    );
    canvas.drawCircle(Offset(size.width * 0.52, size.height * 0.44), size.width * 0.2, skin);
    canvas.drawOval(
      Rect.fromCenter(center: Offset(size.width * 0.53, size.height * 0.58), width: size.width * 0.22, height: size.height * 0.2),
      skin,
    );
    canvas.drawCircle(Offset(size.width * 0.43, size.height * 0.49), size.width * 0.035, blush);
    canvas.drawCircle(Offset(size.width * 0.61, size.height * 0.49), size.width * 0.035, blush);

    final smile = Paint()
      ..color = const Color(0xFF6D3D34)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(
      Rect.fromCenter(center: Offset(size.width * 0.53, size.height * 0.49), width: size.width * 0.12, height: size.width * 0.1),
      0.18,
      2.25,
      false,
      smile,
    );
    canvas.drawOval(
      Rect.fromCenter(center: Offset(size.width * 0.48, size.height * 0.28), width: size.width * 0.45, height: size.height * 0.25),
      hair,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class NotificationButton extends StatelessWidget {
  const NotificationButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        IconButton(
          tooltip: 'Notifications',
          onPressed: () {},
          icon: const Icon(Icons.notifications_none_rounded),
          style: IconButton.styleFrom(
            fixedSize: const Size.square(48),
            padding: EdgeInsets.zero,
            backgroundColor: AppColors.peach,
            foregroundColor: AppColors.textHigh,
            shape: const CircleBorder(),
          ),
        ),
        Positioned(
          right: 6,
          top: 7,
          child: Container(
            width: 10,
            height: 10,
            decoration: BoxDecoration(
              color: AppColors.rose,
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.peach, width: 1.5),
            ),
          ),
        ),
      ],
    );
  }
}
