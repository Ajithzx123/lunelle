import 'package:flutter/foundation.dart';

import '../../data/datasources/dashboard_local_datasource.dart';
import '../../data/repositories/dashboard_repository.dart';
import '../../domain/entities/dashboard_card_entity.dart';
import '../../domain/usecases/get_dashboard_cards_usecase.dart';

class DashboardViewModel extends ChangeNotifier {
  DashboardViewModel()
    : _getDashboardCardsUseCase = GetDashboardCardsUseCase(
        DashboardRepository(const DashboardLocalDataSource()),
      ) {
    load();
  }

  final GetDashboardCardsUseCase _getDashboardCardsUseCase;

  List<DashboardCardEntity> cards = const [];

  void load() {
    cards = _getDashboardCardsUseCase();
    notifyListeners();
  }
}
