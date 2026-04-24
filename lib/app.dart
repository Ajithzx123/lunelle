import 'package:flutter/material.dart';
import 'core/theme/app_typography.dart';
import 'core/theme/app_colors.dart';

import 'global_providers/app_providers.dart';
import 'modules/navigation/presentation/view/main_tabs_view.dart';

class LunelleApp extends StatelessWidget {
  const LunelleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return AppProviders(
      child: MaterialApp(
        title: 'Lunelle',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: AppColors.primary, 
            brightness: Brightness.light,
          ),
          scaffoldBackgroundColor: AppColors.background,
          textTheme: AppTypography.textTheme,
          useMaterial3: true,
        ),
        home: const MainTabsView(),
      ),
    );
  }
}
