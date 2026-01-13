
import 'package:flutter/material.dart';
import 'package:practice/dashboard_screen/dashboard_stats/presentation/widgets/quick_action_tile.dart';

import '../../../recent_application/presentation/pages/loan_list.dart';
import '../../domain/entities/quick_link_entities.dart';
import '../../../recent_application/domain/entities/recent_application.dart';

class QuickActionsGrid extends StatelessWidget {
  const QuickActionsGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final actions = [
      QuickAction(icon: Icons.add_circle_rounded, title: 'New Loan', onTap: () {}),
      QuickAction(icon: Icons.person_rounded, title: 'Profile', onTap: () {}),
      QuickAction(icon: Icons.history_rounded, title: 'Loan History', onTap: () {Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => LoanHistoryPage(filter: LoanStatus.approved),
        ),
      );
      }),
      QuickAction(icon: Icons.support_agent_rounded, title: 'Support', onTap: () {}),
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: actions.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
          childAspectRatio: 1.2,
        ),
        itemBuilder: (context, index) {
          return QuickActionTile(action: actions[index]);
        },
      ),
    );
  }
}


