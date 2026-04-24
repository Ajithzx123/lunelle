enum DashboardCardDestination { none, health }

class DashboardCardEntity {
  const DashboardCardEntity({
    required this.title,
    required this.subtitle,
    this.destination = DashboardCardDestination.none,
  });

  final String title;
  final String subtitle;
  final DashboardCardDestination destination;
}
