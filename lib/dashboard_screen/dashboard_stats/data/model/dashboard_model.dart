
import 'dart:convert';

import 'package:practice/core/utils/parse_helper.dart';

import '../../domain/entities/dashboard_stats.dart';

DashBoardJsonModel dashBoardJsonModelFromJson(String str) => DashBoardJsonModel.fromJson(json.decode(str));

String dashBoardJsonModelToJson(DashBoardJsonModel data) => json.encode(data.toJson());

class DashBoardJsonModel {
  DashboardStats dashboardStats;

  DashBoardJsonModel({
    required this.dashboardStats,
  });

  factory DashBoardJsonModel.fromJson(Map<String, dynamic> json) => DashBoardJsonModel(
    dashboardStats: DashboardStats.fromJson(json["dashboard_stats"]),
  );

  Map<String, dynamic> toJson() => {
    "dashboard_stats": dashboardStats.toJson(),
  };
}

class DashboardStats {
  int? totalApplications;
  int? approvedApplications;
  int? pendingApplications;
  int? rejectedApplications;


  DashboardStats({
    required this.totalApplications,
    required this.approvedApplications,
    required this.pendingApplications,
    required this.rejectedApplications,

  });

  factory DashboardStats.fromJson(Map<String, dynamic> json) => DashboardStats(
    totalApplications: parseInt(json["totalApplications"]),
    approvedApplications: parseInt(json["approvedApplications"]),
    pendingApplications:parseInt( json["pendingApplications"]),
    rejectedApplications: parseInt(json["rejectedApplications"]),

  );

  Map<String, dynamic> toJson() => {
    "totalApplications": totalApplications,
    "approvedApplications": approvedApplications,
    "pendingApplications": pendingApplications,
    "rejectedApplications": rejectedApplications,

  };
  DashboardStatsEntity toDomain()=> DashboardStatsEntity(total: totalApplications, approved: approvedApplications, pending: pendingApplications, rejected: rejectedApplications);

}


// class LoansByBusinessType {
//   String type;
//   int count;
//   int percentage;
//
//   LoansByBusinessType({
//     required this.type,
//     required this.count,
//     required this.percentage,
//   });
//
//   factory LoansByBusinessType.fromJson(Map<String, dynamic> json) => LoansByBusinessType(
//     type: json["type"],
//     count: json["count"],
//     percentage: json["percentage"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "type": type,
//     "count": count,
//     "percentage": percentage,
//   };
// }
//
// class LoansByPurpose {
//   String purpose;
//   int count;
//   int totalAmount;
//
//   LoansByPurpose({
//     required this.purpose,
//     required this.count,
//     required this.totalAmount,
//   });
//
//   factory LoansByPurpose.fromJson(Map<String, dynamic> json) => LoansByPurpose(
//     purpose: json["purpose"],
//     count: json["count"],
//     totalAmount: json["totalAmount"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "purpose": purpose,
//     "count": count,
//     "totalAmount": totalAmount,
//   };
// }
//
// class MonthlyTrend {
//   String month;
//   int applications;
//   int approved;
//   int disbursed;
//
//   MonthlyTrend({
//     required this.month,
//     required this.applications,
//     required this.approved,
//     required this.disbursed,
//   });
//
//   factory MonthlyTrend.fromJson(Map<String, dynamic> json) => MonthlyTrend(
//     month: json["month"],
//     applications: json["applications"],
//     approved: json["approved"],
//     disbursed: json["disbursed"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "month": month,
//     "applications": applications,
//     "approved": approved,
//     "disbursed": disbursed,
//   };
// }
