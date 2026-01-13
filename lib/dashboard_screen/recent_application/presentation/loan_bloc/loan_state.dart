import 'package:equatable/equatable.dart';
import 'package:practice/dashboard_screen/recent_application/domain/entities/recent_application.dart';

import '../../../dashboard_stats/domain/entities/dashboard_stats.dart';
import '../../data/model/loan_application_json_model.dart' show LoanApplication;

class LoanState extends Equatable {
  final bool isLoading;
  final String? errorMessage;
  final List<LoanApplicationEntity> loanApplication;

  const LoanState({
    required this.isLoading,
    required this.errorMessage,
    required this.loanApplication,
  });

  factory LoanState.empty() => const LoanState(
    isLoading: false,
    errorMessage: null,
    loanApplication: [],
  );

  LoanState copyWith({
    bool? isLoading,
    String? errorMessage,
    List<LoanApplicationEntity>? loanApplication,
  }) {
    return LoanState(
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      loanApplication: loanApplication ?? this.loanApplication,
    );
  }

  @override
  List<Object?> get props => [isLoading, errorMessage, loanApplication];
}

