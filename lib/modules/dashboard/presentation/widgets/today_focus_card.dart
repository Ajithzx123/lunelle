import 'package:flutter/material.dart';
import 'package:lunelle/core/theme/app_colors.dart';
import 'package:lunelle/core/theme/app_typography.dart';
import 'package:lunelle/core/widgets/soft_panel.dart';

class TodayFocusCard extends StatelessWidget {
  const TodayFocusCard({super.key});

  @override
  Widget build(BuildContext context) {
    return SoftPanel(
      color: const Color(0xFFFFF8EF),
      padding: const EdgeInsets.fromLTRB(18, 18, 18, 14),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final compact = constraints.maxWidth < 380;

          return Column(
            children: [
              compact ? const TodayFocusCompactHeader() : const TodayFocusHeader(),
              const SizedBox(height: 16),
              const FocusTaskRow(
                icon: Icons.water_drop_outlined,
                iconBackground: AppColors.aquaSoft,
                iconColor: Color(0xFF52BCE6),
                title: 'Hydrate well',
                subtitle: 'Aim for 8-10 glasses of water',
              ),
              const FocusDivider(),
              const FocusTaskRow(
                icon: Icons.self_improvement_rounded,
                iconBackground: Color(0xFFF1EAFE),
                iconColor: AppColors.lavender,
                title: '5-min mindfulness',
                subtitle: 'Breathe, relax and center yourself',
              ),
              const FocusDivider(),
              const FocusTaskRow(
                icon: Icons.restaurant_menu_rounded,
                iconBackground: Color(0xFFEAF5E5),
                iconColor: Color(0xFF6BAB67),
                title: 'Nourish your body',
                subtitle: 'Add something green to your meals',
              ),
            ],
          );
        },
      ),
    );
  }
}

class TodayFocusHeader extends StatelessWidget {
  const TodayFocusHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        FocusHeaderIcon(),
        SizedBox(width: 12),
        Expanded(child: TodayFocusTitleBlock()),
        SizedBox(width: 10),
        FocusActionButton(),
      ],
    );
  }
}

class TodayFocusCompactHeader extends StatelessWidget {
  const TodayFocusCompactHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        Row(
          children: [
            FocusHeaderIcon(),
            SizedBox(width: 12),
            Expanded(child: TodayFocusTitleBlock()),
          ],
        ),
        SizedBox(height: 12),
        Align(alignment: Alignment.centerLeft, child: FocusActionButton()),
      ],
    );
  }
}

class FocusHeaderIcon extends StatelessWidget {
  const FocusHeaderIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40,
      height: 40,
      alignment: Alignment.center,
      decoration: const BoxDecoration(color: AppColors.roseSoft, shape: BoxShape.circle),
      child: const Icon(Icons.track_changes_rounded, color: AppColors.rose, size: 25),
    );
  }
}

class TodayFocusTitleBlock extends StatelessWidget {
  const TodayFocusTitleBlock({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = context.textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Today's focus",
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: textTheme.titleLarge?.copyWith(color: AppColors.textHigh),
        ),
        const SizedBox(height: 3),
        Text(
          'Small steps, big difference.',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: textTheme.bodyMedium?.copyWith(color: AppColors.textMedium, fontWeight: FontWeight.w600),
        ),
      ],
    );
  }
}

class FocusActionButton extends StatelessWidget {
  const FocusActionButton({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = context.textTheme;

    return TextButton.icon(
      onPressed: () {},
      iconAlignment: IconAlignment.end,
      icon: const Icon(Icons.arrow_forward_rounded, size: 18),
      label: Text(
        'View full plan',
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w800),
      ),
      style: TextButton.styleFrom(
        fixedSize: const Size(160, 40),
        padding: const EdgeInsets.symmetric(horizontal: 12),
        backgroundColor: AppColors.primarySoft,
        foregroundColor: AppColors.primary,
        shape: const StadiumBorder(),
      ),
    );
  }
}

class FocusTaskRow extends StatelessWidget {
  const FocusTaskRow({
    super.key,
    required this.icon,
    required this.iconBackground,
    required this.iconColor,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final Color iconBackground;
  final Color iconColor;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final textTheme = context.textTheme;

    return SizedBox(
      height: 62,
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            alignment: Alignment.center,
            decoration: BoxDecoration(color: iconBackground, shape: BoxShape.circle),
            child: Icon(icon, color: iconColor, size: 24),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.titleSmall?.copyWith(color: AppColors.textHigh),
                ),
                const SizedBox(height: 3),
                Text(
                  subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.supportingText.copyWith(color: AppColors.textMedium, fontWeight: FontWeight.w500),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Container(
            width: 24,
            height: 24,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: const Color(0xFFD8D2D4), width: 1.5),
            ),
          ),
        ],
      ),
    );
  }
}

class FocusDivider extends StatelessWidget {
  const FocusDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return const Divider(height: 1, thickness: 1, indent: 54, color: Color(0xFFF0E8E4));
  }
}
