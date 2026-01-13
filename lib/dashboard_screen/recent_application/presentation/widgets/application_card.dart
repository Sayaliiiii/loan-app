import 'package:flutter/material.dart';
import '../../data/model/loan_application_json_model.dart' show LoanApplication;
import '../../domain/entities/recent_application.dart';

class ApplicationCard extends StatelessWidget {
  final LoanApplicationEntity application;

  const ApplicationCard({super.key, required this.application});

  Color _statusColor(String status) {
    switch (status.toLowerCase()) {
      case 'approved':
        return Colors.green;
      case 'rejected':
        return Colors.red;
      case 'pending':
      default:
        return Colors.orange;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.05),
            blurRadius: 12,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: Row(
        children: [
          /// Left info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(application.applicantName,
                    style: theme.textTheme.titleMedium
                        ?.copyWith(fontWeight: FontWeight.bold)),

                const SizedBox(height: 4),

                Text(application?.businessName ?? "Business",
                    style: theme.textTheme.bodySmall
                        ?.copyWith(color: Colors.grey)),

                const SizedBox(height: 10),

                Text("₹ ${application.requestedAmount.toStringAsFixed(0)}",
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Colors.indigo,
                    )),
              ],
            ),
          ),

          /// Status Badge
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: _statusColor(application.status.name).withOpacity(.15),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              application.status.name.toUpperCase(),
              style: TextStyle(
                color: _statusColor(application.status.name),
                fontWeight: FontWeight.w600,
              ),
            ),
          )
        ],
      ),
    );
  }
}
