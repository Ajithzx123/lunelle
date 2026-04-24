import '../entities/dashboard_card_entity.dart';
import '../../data/repositories/dashboard_repository.dart';

class GetDashboardCardsUseCase {
  GetDashboardCardsUseCase(this._repository);

  final DashboardRepository _repository;

  List<DashboardCardEntity> call() {
    return _repository.getCards();
  }
}
