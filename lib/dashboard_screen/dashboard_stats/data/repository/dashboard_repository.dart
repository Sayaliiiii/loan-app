import 'dart:convert';


import '../../../../core/dio_client.dart';

import '../../domain/entities/dashboard_stats.dart';
import '../../domain/repositories/dashboard_respoitory.dart';
import '../model/dashboard_model.dart';
import '../../../recent_application/data/model/loan_application_json_model.dart';
import '../../../recent_application/domain/entities/recent_application.dart';


class RestApiRepository extends DashboardRepository{
  final ApiServices apiServices;

  RestApiRepository({required this.apiServices});

  @override
  Future<DashboardStatsEntity> getDashboardStats() async {
    try {
      final response = await apiServices.getRequest(
        urlEndpoint: "https://gist.githubusercontent.com/rishimalgwa/4d3d4d0e8e270f4ba8af64a3d4099e5c/raw/bd7d9bf50692d284500523ac97f46b93da97aa9f/gistfile1.txt",
      );

      final data = response.data is String
          ? json.decode(response.data)
          : response.data;

      final model = DashBoardJsonModel.fromJson(data);

      return model.dashboardStats.toDomain();

    } catch (e,stackTrace) {
      throw Exception("Dashboard API failed: ${e}$stackTrace}");
    }
  }
  @override
  Future<List<LoanApplicationEntity>> getLoanApplications() async {
    try {
      final response = await apiServices.getRequest(
        urlEndpoint:
        "https://gist.githubusercontent.com/rishimalgwa/d8edc5edadb4e1e06cec67c8748c1939/raw/b266e383cbb321b02554180639f8e2f8e52b865a/gistfile1.txt",
      );

      final data = response!.data is String
          ? json.decode(response.data)
          : response.data;

      final model = LoanApplicationJsonModel.fromJson(data);

      final entities = model.loanApplications
          .map((e) => e.toDomain())
          .toList();

      return entities;
    } catch (e, stackTrace) {
      throw Exception(
        "Loan Applications API failed: $e\n$stackTrace",
      );
    }
  }

}