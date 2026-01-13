import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:practice/core/utils/system_design/text_styles.dart';
import 'package:practice/dashboard_screen/recent_application/presentation/loan_bloc/loan_bloc.dart';
import 'package:practice/dashboard_screen/recent_application/presentation/loan_bloc/loan_state.dart';

import '../../domain/entities/recent_application.dart';
import '../loan_bloc/loan_event.dart';
import '../widgets/application_card.dart';

class ApplicationList extends StatelessWidget {
  const ApplicationList({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Application List',
          style: TextStyleUtils.h18Medium.copyWith(color: Colors.white),
        ),
        backgroundColor: Colors.indigo,
      ),
      body: BlocBuilder<LoanBloc, LoanState>(
        builder: (context, state) {
          if (state.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          final pendingLoans =
              state.loanApplication
                  .where((e) => e.status == LoanStatus.pending)
                  .toList();

          if (pendingLoans.isEmpty) {
            return const Center(child: Text("No pending applications"));
          }

          return ListView.builder(
            itemCount: pendingLoans.length,
            itemBuilder: (context, index) {
              final loan = pendingLoans[index];

              return Dismissible(
                key: ValueKey(loan.id),
                direction: DismissDirection.horizontal,

                confirmDismiss: (direction) async {
                  final isApprove = direction == DismissDirection.startToEnd;

                  return await showDialog(
                    context: context,
                    builder:
                        (_) => AlertDialog(
                          title: Text(isApprove ? "Approve?" : "Reject?"),
                          content: Text(
                            "Do you want to ${isApprove ? "approve" : "reject"} this application?",
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context, false),
                              child: const Text("Cancel"),
                            ),
                            ElevatedButton(
                              onPressed: () => Navigator.pop(context, true),
                              child: const Text("Yes"),
                            ),
                          ],
                        ),
                  );
                },

                onDismissed: (direction) {
                  Future.microtask(() {
                    if (direction == DismissDirection.startToEnd) {
                      context.read<LoanBloc>().add(ApproveLoan(loan.id));
                    } else {
                      context.read<LoanBloc>().add(RejectLoan(loan.id));
                    }
                  });
                },

                background: _swipeBg(
                  Colors.green,
                  Icons.check,
                  Alignment.centerLeft,
                ),
                secondaryBackground: _swipeBg(
                  Colors.red,
                  Icons.close,
                  Alignment.centerRight,
                ),

                child: ApplicationCard(application: loan),
              );
            },
          );
        },
      ),
    );
  }

  Widget _swipeBg(Color color, IconData icon, Alignment align) {
    return Container(
      color: color,
      alignment: align,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Icon(icon, color: Colors.white, size: 32),
    );
  }
}
