import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../dashboard/presentation/view/dashboard_view.dart';
import '../../../health/presentation/view/all_health_data_view.dart';
import '../../../insights/presentation/view/insights_view.dart';
import '../../../profile/presentation/view/profile_view.dart';
import '../widgets/lunelle_bottom_bar.dart';

class MainTabsView extends StatefulWidget {
  const MainTabsView({super.key});

  @override
  State<MainTabsView> createState() => _MainTabsViewState();
}

class _MainTabsViewState extends State<MainTabsView> {
  var _selectedIndex = 0;

  static const _pages = [
    DashboardView(),
    AllHealthDataView(),
    InsightsView(),
    ProfileView(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.secondarySoft,
      body: IndexedStack(
        index: _selectedIndex,
        children: _pages,
      ),
      bottomNavigationBar: LunelleBottomBar(
        selectedIndex: _selectedIndex,
        onSelected: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
    );
  }
}
