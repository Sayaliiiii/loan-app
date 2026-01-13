import 'package:flutter/material.dart';
import 'package:practice/dashboard_screen/recent_application/presentation/widgets/status_card.dart';

import '../../data/model/loan_application_json_model.dart';
import '../../domain/entities/recent_application.dart';
import 'card_conatiner.dart';

class BackCard extends StatelessWidget {
  final LoanApplicationEntity? application;

  const BackCard({super.key, required this.application});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Header
          Text(
            "Applicant Details",
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),

          _InfoRow(icon: Icons.phone, label: 'Phone', value: application?.phone ?? '--'),
          const SizedBox(height: 12),
          _InfoRow(icon: Icons.email, label: 'Email', value: application?.email ?? '--'),
          const SizedBox(height: 12),
          _InfoRow(icon: Icons.schedule, label: 'Tenure', value: "${application?.tenure ?? '--'} months"),
          const SizedBox(height: 12),
          _InfoRow(icon: Icons.confirmation_number, label: 'Application No', value: application?.applicationNumber ?? '--'),

          const Spacer(),

          // Align(
          //   alignment: Alignment.bottomRight,
          //   child: StatusChip(status: application?.status ?? ''),
          // )
        ],
      ),
    );

  }
}
class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 20, color: theme.colorScheme.primary),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: theme.textTheme.labelSmall?.copyWith(
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

