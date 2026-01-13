import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:practice/dashboard_screen/recent_application/presentation/loan_bloc/loan_bloc.dart';
import 'package:practice/dashboard_screen/recent_application/presentation/loan_bloc/loan_state.dart';

import '../../../dashboard_stats/presentation/dashboard_bloc/dashboard_bloc.dart';
import '../../../dashboard_stats/presentation/dashboard_bloc/dashboard_event.dart';
import '../../../dashboard_stats/presentation/dashboard_bloc/dashboard_state.dart';
import '../loan_bloc/loan_event.dart';
import '../widgets/flip_card.dart';

class RecentApplicationsList extends StatefulWidget {
  const RecentApplicationsList({super.key});

  @override
  State<RecentApplicationsList> createState() => _RecentApplicationsListState();
}

class _RecentApplicationsListState extends State<RecentApplicationsList> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    context.read<LoanBloc>().add(LoanApplicationLoaded());
  }
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LoanBloc, LoanState>(builder: (context, state) {
      if(state.isLoading){
        return CircularProgressIndicator();
      }
      return SizedBox(
        height: 340,
        child: ListView.builder(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          scrollDirection: Axis.horizontal,
          itemCount: state.loanApplication.length,
          itemBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.only(right: 16),
              child: FlipCard(application: state.loanApplication[index]),
            );
          },
        ),
      );



    },);



  }
}
