import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:lunelle/core/theme/app_colors.dart';
import '../widgets/dashboard_header.dart';
import '../widgets/pregnancy_progress_card.dart';
import '../widgets/health_score_card.dart';
import '../widgets/metric_cards_row.dart';
import '../widgets/smart_insight_card.dart';
import '../widgets/today_focus_card.dart';

class DashboardView extends StatelessWidget {
  const DashboardView({super.key});

  static const double _contentMaxWidth = 390.0;
  static const double _cardGap = 16.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final horizontalPadding = constraints.maxWidth < 390 ? 16.0 : 20.0;
            final contentWidth = math.max(
              0.0,
              math.min(
                _contentMaxWidth,
                constraints.maxWidth - horizontalPadding * 2,
              ),
            );

            return Column(
              children: [
                Padding(
                  padding: EdgeInsets.fromLTRB(
                    horizontalPadding,
                    20,
                    horizontalPadding,
                    24,
                  ),
                  child: Center(
                    child: SizedBox(
                      width: contentWidth,
                      child: const DashboardHeader(),
                    ),
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    padding: EdgeInsets.fromLTRB(
                      horizontalPadding,
                      0,
                      horizontalPadding,
                      28,
                    ),
                    child: Center(
                      child: SizedBox(
                        width: contentWidth,
                        child: const Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            PregnancyProgressCard(),
                            SizedBox(height: _cardGap),
                            HealthScoreCard(),
                            SizedBox(height: _cardGap),
                            MetricCardsRow(),
                            SizedBox(height: _cardGap),
                            SmartInsightCard(),
                            SizedBox(height: _cardGap),
                            TodayFocusCard(),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
