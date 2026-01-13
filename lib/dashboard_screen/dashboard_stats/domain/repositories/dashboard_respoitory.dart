
import '../../../recent_application/domain/entities/recent_application.dart';
import '../entities/dashboard_stats.dart';

abstract class DashboardRepository {
  Future<DashboardStatsEntity> getDashboardStats();
  Future<List<LoanApplicationEntity>> getLoanApplications();
}