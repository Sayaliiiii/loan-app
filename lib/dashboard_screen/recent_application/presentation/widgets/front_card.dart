import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:practice/core/utils/functionality/utility.dart';
import 'package:practice/core/utils/system_design/text_styles.dart';
import 'package:practice/dashboard_screen/recent_application/presentation/pages/application_list.dart';
import 'package:practice/dashboard_screen/recent_application/presentation/widgets/status_card.dart';

import '../../data/model/loan_application_json_model.dart';
import '../../domain/entities/recent_application.dart';
import 'card_conatiner.dart' show CardContainer;

class FrontCard extends StatelessWidget {
  final LoanApplicationEntity? application;

  const FrontCard({required this.application});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Align(
            alignment: Alignment.topRight,
            child: StatusChip(status: application?.status.name ?? ''),
          ),

          // const Spacer(),

          Text(
            application?.applicantName ?? '',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),

          const SizedBox(height: 8),

          /// Amount
          Text(
            Utility.formatIndianCurrency(
                application?.requestedAmount.toString() ?? ''),
            style: theme.textTheme.headlineSmall?.copyWith(
              color: Colors.indigo,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 6),

          Text(
            "Loan Requested",
            style: theme.textTheme.bodySmall?.copyWith(color: Colors.grey),
          ),

          // const Spacer(),

          /// Application number
          Text(
            "App No: ${application?.applicationNumber ?? '--'}",
            style: theme.textTheme.labelMedium?.copyWith(
              color: Colors.grey.shade700,
            ),
          ),
          SizedBox(height: 40,),
        Center(
          child: TextButton(child: Text('Tap to view more details',style: TextStyleUtils.h16Medium)
            ,onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) {
                return ApplicationList();
              },));
            },
            ),
        )
        ],
      ),
    );
  }
}
