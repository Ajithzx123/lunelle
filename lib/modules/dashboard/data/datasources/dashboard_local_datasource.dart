import '../../domain/entities/dashboard_card_entity.dart';
import '../models/dashboard_card_model.dart';

class DashboardLocalDataSource {
  const DashboardLocalDataSource();

  List<DashboardCardModel> fetchCards() {
    return const [
      DashboardCardModel(
        title: 'Band',
        subtitle: 'Connection status and battery insights',
      ),
      DashboardCardModel(
        title: 'Chat',
        subtitle: 'Messages, nudges, and care history',
      ),
      DashboardCardModel(
        title: 'Profile',
        subtitle: 'Preferences, routines, and account details',
      ),
      DashboardCardModel(
        title: 'Health',
        subtitle: 'Fetch smartwatch and phone health data',
        destination: DashboardCardDestination.health,
      ),
    ];
  }
}
