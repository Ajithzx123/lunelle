import '../../domain/entities/dashboard_card_entity.dart';
import '../datasources/dashboard_local_datasource.dart';

class DashboardRepository {
  DashboardRepository(this._localDataSource);

  final DashboardLocalDataSource _localDataSource;

  List<DashboardCardEntity> getCards() {
    return _localDataSource.fetchCards();
  }
}
