import 'package:flutter/material.dart';
import 'package:lunelle/core/theme/app_colors.dart';
import 'package:lunelle/core/theme/app_typography.dart';
import 'package:lunelle/core/widgets/soft_panel.dart';

class SmartInsightCard extends StatelessWidget {
  const SmartInsightCard({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = context.textTheme;

    return SoftPanel(
      color: const Color(0xFFFFF7EC),
      padding: const EdgeInsets.fromLTRB(16, 16, 14, 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 40,
            height: 40,
            alignment: Alignment.center,
            decoration: const BoxDecoration(color: Color(0xFFFFE6C8), shape: BoxShape.circle),
            child: const Icon(Icons.tips_and_updates_outlined, color: Color(0xFFE99D33), size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        'Smart insight',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: textTheme.titleLarge?.copyWith(color: AppColors.textHigh),
                      ),
                    ),
                    const SizedBox(width: 6),
                    const Icon(Icons.auto_awesome_rounded, color: AppColors.warning, size: 18),
                  ],
                ),
                const SizedBox(height: 6),
                Text('Your sleep and activity are looking good!', style: textTheme.bodyMedium?.copyWith(color: AppColors.textHigh)),
                const SizedBox(height: 3),
                Text(
                  'A short walk after meals can help with energy and digestion.',

                  style: textTheme.bodyMedium?.copyWith(color: AppColors.textMedium),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          SizedBox(width: 92, height: 76, child: CustomPaint(painter: const MotherTeaPainter())),
        ],
      ),
    );
  }
}

class MotherTeaPainter extends CustomPainter {
  const MotherTeaPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final leaf = Paint()..color = const Color(0xFFC9D5A1);
    for (var i = 0; i < 4; i++) {
      canvas.drawOval(
        Rect.fromCenter(center: Offset(size.width * (0.18 + i * 0.12), size.height * (0.78 - i * 0.04)), width: 13, height: 31),
        leaf,
      );
      canvas.drawOval(
        Rect.fromCenter(center: Offset(size.width * (0.88 - i * 0.1), size.height * (0.78 - i * 0.05)), width: 12, height: 28),
        leaf,
      );
    }

    final heart = Paint()
      ..color = AppColors.rose.withValues(alpha: 0.18)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;
    final heartPath = Path()
      ..moveTo(size.width * 0.18, size.height * 0.32)
      ..cubicTo(size.width * 0.05, size.height * 0.17, size.width * 0.26, size.height * 0.08, size.width * 0.28, size.height * 0.26)
      ..cubicTo(size.width * 0.34, size.height * 0.06, size.width * 0.54, size.height * 0.17, size.width * 0.43, size.height * 0.33)
      ..lineTo(size.width * 0.31, size.height * 0.47);
    canvas.drawPath(heartPath, heart);

    final hair = Paint()..color = const Color(0xFF6A3928);
    final skin = Paint()..color = const Color(0xFFEFA58A);
    final shirt = Paint()..color = const Color(0xFFF58679);
    final cup = Paint()..color = const Color(0xFFFFF8EA);

    canvas.drawCircle(Offset(size.width * 0.63, size.height * 0.24), 17, hair);
    canvas.drawCircle(Offset(size.width * 0.58, size.height * 0.32), 14, skin);
    canvas.drawCircle(Offset(size.width * 0.74, size.height * 0.14), 10, hair);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: Offset(size.width * 0.59, size.height * 0.72), width: size.width * 0.48, height: size.height * 0.58),
        const Radius.circular(24),
      ),
      shirt,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: Offset(size.width * 0.52, size.height * 0.57), width: 23, height: 26),
        const Radius.circular(6),
      ),
      cup,
    );

    final line = Paint()
      ..color = const Color(0xFF6D3D34)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(Rect.fromCenter(center: Offset(size.width * 0.58, size.height * 0.31), width: 12, height: 9), 0.2, 2.0, false, line);
    canvas.drawLine(Offset(size.width * 0.46, size.height * 0.52), Offset(size.width * 0.32, size.height * 0.66), line);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
