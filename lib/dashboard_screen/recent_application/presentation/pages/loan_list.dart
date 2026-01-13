import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/model/loan_application_json_model.dart';
import '../../domain/entities/recent_application.dart';
import '../loan_bloc/loan_bloc.dart';
import '../loan_bloc/loan_state.dart';
import 'package:flutter/material.dart';
class LoanHistoryPage extends StatelessWidget {
  final LoanStatus filter;

  const LoanHistoryPage({required this.filter});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(filter.name.toUpperCase())),
      body: BlocBuilder<LoanBloc, LoanState>(
        builder: (context, state) {
          final list = state.loanApplication!
              .where((e) => e.status == filter)
              .toList();

          print('list $list');

          if (list.isEmpty) {
            return Center(child: Text("No loans found"));
          }

          return ListView.builder(
            itemCount: list.length,
            itemBuilder: (context, index) {
              final loan = list[index];
              return LoanCard(loan: loan);
            },
          );
        },
      ),
    );
  }
}


class LoanCard extends StatelessWidget {
  final LoanApplicationEntity loan;

  const LoanCard({super.key, required this.loan});

  Color _statusColor() {
    switch (loan.status) {
      case LoanStatus.approved:
        return Colors.green;
      case LoanStatus.rejected:
        return Colors.red;
      case LoanStatus.pending:
        return Colors.orange;
      case LoanStatus.underReview:
        return Colors.blue;
    }
    return Colors.grey;
  }

  String _businessLabel() {
    return loan.businessName.replaceAll('_', ' ').toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),

        title: Text(
          loan.applicantName,
          style: const TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 16,
          ),
        ),

        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 6),
            Text(_businessLabel(),
                style: const TextStyle(color: Colors.grey)),
            const SizedBox(height: 6),
            Text(
              "₹ ${loan.requestedAmount.toStringAsFixed(0)}",
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),

        trailing: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: _statusColor().withOpacity(0.15),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            loan.status.name.toUpperCase(),
            style: TextStyle(
              color: _statusColor(),
              fontWeight: FontWeight.w700,
              fontSize: 12,
            ),
          ),
        ),
      ),
    );
  }
}
