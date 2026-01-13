import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:practice/dashboard_screen/recent_application/presentation/loan_bloc/loan_event.dart';
import 'package:practice/dashboard_screen/recent_application/presentation/loan_bloc/loan_state.dart';

import '../../../dashboard_stats/domain/repositories/dashboard_respoitory.dart';
import '../../domain/entities/recent_application.dart';


class LoanBloc extends Bloc<LoanEvent,LoanState>{
  final DashboardRepository _dashBoardRepository;
  LoanBloc(this._dashBoardRepository):super(LoanState(isLoading: false,errorMessage: '',loanApplication: [])){

    on<LoanApplicationLoaded>(fetchLoanApplication);
    on<ApproveLoan>((event, emit) {
      final updated = state.loanApplication!.map((loan) {
        if (loan.id == event.id) {
          return loan.copyWith(status: LoanStatus.approved);  // 🔥
        }
        return loan;
      }).toList();

      emit(state.copyWith(loanApplication: updated));
    });

    on<RejectLoan>((event, emit) {
      final updated = state.loanApplication!.map((loan) {
        if (loan.id == event.id) {
          return loan.copyWith(status: LoanStatus.rejected); // 🔥
        }
        return loan;
      }).toList();

      emit(state.copyWith(loanApplication: updated));
    });



  }


  Future<void> fetchLoanApplication(LoanApplicationLoaded event, Emitter<LoanState> emit) async {
    try{
      emit(state.copyWith(isLoading: true));
      print('EMIT loading true');

      final getLoanApplication = await _dashBoardRepository.getLoanApplications();
      print('API DONE');
      // print('getStats${getLoanApplication.rejected}');

      emit(state.copyWith(isLoading: false,loanApplication: getLoanApplication  ));
      print('EMIT loading false');

    }catch(e)
    {
      debugPrint('error $e');
    }

  }



}