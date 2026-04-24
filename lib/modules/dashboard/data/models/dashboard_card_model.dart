import '../../domain/entities/dashboard_card_entity.dart';

class DashboardCardModel extends DashboardCardEntity {
  const DashboardCardModel({
    required super.title,
    required super.subtitle,
    super.destination,
  });
}
