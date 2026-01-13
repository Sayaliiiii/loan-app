import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/repositories/dashboard_respoitory.dart';
import 'dashboard_event.dart';
import 'dashboard_state.dart';

class DashBoardBloc extends Bloc<DashBoardStatisticEvent,DashboardState>{
  final DashboardRepository _dashBoardRepository;
  DashBoardBloc(this._dashBoardRepository):super(DashboardState(isLoading: false, dashboardStatsEntity: null,errorMessage: '',)){
    on<DashBoardLoaded>(fetchStats);
  }


  Future<void> fetchStats(DashBoardLoaded event, Emitter<DashboardState> emit) async {
    try{
      emit(state.copyWith(isLoading: true));
      print('EMIT loading true');

      final getStats = await _dashBoardRepository.getDashboardStats();
      print('API DONE');
      print('getStats${getStats.rejected}');

      emit(state.copyWith(isLoading: false, dashboardStatsEntity: getStats));
      print('EMIT loading false');

    }catch(e)
    {
      debugPrint('error $e');
    }

  }




}