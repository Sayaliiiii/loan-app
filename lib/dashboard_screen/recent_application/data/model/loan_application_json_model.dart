// To parse this JSON data, do
//
//     final loanApplicationJsonModel = loanApplicationJsonModelFromJson(jsonString);

import 'dart:convert';

import '../../domain/entities/recent_application.dart';

LoanApplicationJsonModel loanApplicationJsonModelFromJson(String str) => LoanApplicationJsonModel.fromJson(json.decode(str));

String loanApplicationJsonModelToJson(LoanApplicationJsonModel data) => json.encode(data.toJson());

class LoanApplicationJsonModel {
  List<LoanApplication> loanApplications;

  LoanApplicationJsonModel({
    required this.loanApplications,
  });

  factory LoanApplicationJsonModel.fromJson(Map<String, dynamic> json) => LoanApplicationJsonModel(
    loanApplications: List<LoanApplication>.from(json["loan_applications"].map((x) => LoanApplication.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "loan_applications": List<dynamic>.from(loanApplications.map((x) => x.toJson())),
  };
}

class LoanApplication {
  String id;
  String applicationNumber;
  String status;
  String businessName;
  String applicantName;
  String phone;
  String email;
  int requestedAmount;
  int? approvedAmount;
  int tenure;
  double? interestRate;


  LoanApplication({
    required this.id,
    required this.applicationNumber,
    required this.status,
    required this.businessName,

    required this.applicantName,

    required this.phone,
    required this.email,
    required this.requestedAmount,
    required this.approvedAmount,
    required this.tenure,
    required this.interestRate,

  });

  factory LoanApplication.fromJson(Map<String, dynamic> json) => LoanApplication(
    id: json["id"],
    applicationNumber: json["applicationNumber"],
    status: json["status"],
    businessName: json["businessName"],

    applicantName: json["applicantName"],

    phone: json["phone"],
    email: json["email"],
    requestedAmount: json["requestedAmount"],
    approvedAmount: json["approvedAmount"],
    tenure: json["tenure"],
    interestRate: json["interestRate"]?.toDouble(),

  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "applicationNumber": applicationNumber,
    "status": status,
    "businessName": businessName,

    "applicantName": applicantName,

    "phone": phone,
    "email": email,
    "requestedAmount": requestedAmount,
    "approvedAmount": approvedAmount,
    "tenure": tenure,
    "interestRate": interestRate,

  };
  LoanStatus _mapStatus(String status) {
    print('status::::: $status');
    switch (status.toLowerCase()) {
      case "approved":
        return LoanStatus.approved;
      case "rejected":
        return LoanStatus.rejected;
      case "under_review":
        return LoanStatus.underReview;
      default:
        return LoanStatus.pending;
    }
  }

  LoanApplicationEntity toDomain() {
    return LoanApplicationEntity(
      id: id,
      applicationNumber: applicationNumber,
      status: _mapStatus(status),
      businessName: businessName,
      applicantName: applicantName,
      phone: phone,
      email: email,
      requestedAmount: requestedAmount,
      approvedAmount: approvedAmount,
      tenure: tenure,
      interestRate: interestRate,
    );
  }
}



