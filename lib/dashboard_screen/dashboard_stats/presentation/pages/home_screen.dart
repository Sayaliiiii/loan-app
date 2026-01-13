import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:practice/auth_screens/presentation/auth/pages/login_view.dart';
import 'package:practice/core/utils/system_design/text_styles.dart';
import 'package:practice/dashboard_screen/recent_application/presentation/loan_bloc/loan_bloc.dart';


import '../../../../auth_screens/presentation/auth/bloc/auth_bloc.dart';
import '../../../../auth_screens/presentation/auth/bloc/auth_event.dart';
import '../widgets/stats_Card.dart';
import '../../../recent_application/presentation/loan_bloc/loan_event.dart';
import '../dashboard_bloc/dashboard_bloc.dart';
import '../dashboard_bloc/dashboard_event.dart';
import '../dashboard_bloc/dashboard_state.dart';
import '../widgets/quick_action_widget.dart';
import '../../../recent_application/presentation/pages/recent_application.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    context.read<DashBoardBloc>().add(DashBoardLoaded());
    context.read<LoanBloc>().add(LoanApplicationLoaded());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.indigo,
        title: Text('Home screen',style: TextStyleUtils.h18Medium.copyWith(color: Colors.white),),
        actions: [
          IconButton(
            onPressed: () {
              context.read<AuthBloc>().add(LogOutStarted());
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => LoginView()),
              );
            },
            icon: Icon(Icons.logout,color: Colors.white),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          context.read<DashBoardBloc>().add(DashBoardLoaded());
          context.read<LoanBloc>().add(LoanApplicationLoaded());
        },
        child: SingleChildScrollView(
          child: Column(
            children: [
              BlocBuilder<DashBoardBloc, DashboardState>(
          builder: (context, state) {
            if (state.isLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            final stats = state.dashboardStatsEntity;

            return Padding(
              padding: const EdgeInsets.all(16),
              child: GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.3,
                children: [
                  StatCard(
                    title: "Total Loans",
                    value: stats?.total ?? 0,
                    icon: Icons.list_alt_rounded,
                    gradient: [Colors.indigo, Colors.indigoAccent],
                  ),
                  StatCard(
                    title: "Approved",
                    value: stats?.approved ?? 0,
                    icon: Icons.check_circle_rounded,
                    gradient: [Colors.green.shade400, Colors.green.shade700],
                  ),
                  StatCard(
                    title: "Pending",
                    value: stats?.pending ?? 0,
                    icon: Icons.hourglass_bottom_rounded,
                    gradient: [Colors.orange.shade400, Colors.deepOrange],
                  ),
                  StatCard(
                    title: "Rejected",
                    value: stats?.rejected ?? 0,
                    icon: Icons.cancel_rounded,
                    gradient: [Colors.red.shade400, Colors.redAccent],
                  ),
                ],
              ),
            );
          },
          ),

              QuickActionsGrid(),
              RecentApplicationsList(),
            ],
          ),
        ),
      ),
    );
  }
}
