import 'package:flutter/material.dart';

import '../../domain/entities/dashboard_card_entity.dart';

class DashboardCardTile extends StatelessWidget {
  const DashboardCardTile({super.key, required this.card, this.onTap});

  final DashboardCardEntity card;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: ListTile(
        onTap: onTap,
        title: Text(card.title),
        subtitle: Text(card.subtitle),
        trailing: const Icon(Icons.chevron_right),
      ),
    );
  }
}
