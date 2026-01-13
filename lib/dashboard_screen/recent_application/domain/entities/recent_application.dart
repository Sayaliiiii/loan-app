import '../../data/model/loan_application_json_model.dart';

enum LoanStatus { pending, approved, rejected, underReview }

class LoanApplicationEntity {
  final String id;
  final String applicationNumber;
  final LoanStatus status;   // 🔥 FIXED
  final String businessName;
  final String applicantName;
  final String phone;
  final String email;
  final int requestedAmount;
  final int? approvedAmount;
  final int tenure;
  final double? interestRate;

  const LoanApplicationEntity({
    required this.id,
    required this.applicationNumber,
    required this.status,
    required this.businessName,
    required this.applicantName,
    required this.phone,
    required this.email,
    required this.requestedAmount,
    this.approvedAmount,
    required this.tenure,
    this.interestRate,
  });

  LoanApplicationEntity copyWith({
    LoanStatus? status,
  }) {
    return LoanApplicationEntity(
      id: id,
      applicationNumber: applicationNumber,
      status: status ?? this.status,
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
