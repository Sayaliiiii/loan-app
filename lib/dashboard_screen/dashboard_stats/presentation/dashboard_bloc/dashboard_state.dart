import 'package:equatable/equatable.dart';

import '../../domain/entities/dashboard_stats.dart';
import '../../../recent_application/data/model/loan_application_json_model.dart';

class DashboardState extends Equatable{
  final bool isLoading;
  final DashboardStatsEntity? dashboardStatsEntity;
  final String? errorMessage;

  DashboardState( {
    required this.isLoading,
    required this.dashboardStatsEntity,
    required this.errorMessage,
  });

 factory DashboardState.empty()=>  DashboardState(isLoading: false, dashboardStatsEntity: null, errorMessage: '',);

   DashboardState copyWith({DashboardStatsEntity? dashboardStatsEntity, bool? isLoading, List<LoanApplication>?  loanApplication }) =>
       DashboardState(isLoading: isLoading ?? this.isLoading,
     dashboardStatsEntity: dashboardStatsEntity ?? this.dashboardStatsEntity,
     errorMessage: errorMessage);

  @override
  List<Object?> get props => [
    isLoading,
    dashboardStatsEntity,
  ];

}
