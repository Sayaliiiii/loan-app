import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:practice/dashboard_screen/recent_application/presentation/loan_bloc/loan_bloc.dart';
import 'dashboard_screen/dashboard_stats/data/repository/dashboard_repository.dart';
import 'dashboard_screen/dashboard_stats/presentation/dashboard_bloc/dashboard_bloc.dart';
import 'dashboard_screen/dashboard_stats/presentation/pages/home_screen.dart';
import 'dashboard_screen/dashboard_stats/domain/repositories/dashboard_respoitory.dart';
import 'auth_screens/presentation/auth/bloc/auth_bloc.dart';
import 'auth_screens/presentation/auth/bloc/auth_state.dart';
import 'auth_screens/presentation/auth/pages/otp_screen.dart';
import 'auth_screens/presentation/auth/pages/splash_screen.dart';
import 'core/dio_client.dart';
import 'auth_screens/presentation/auth/pages/login_view.dart';
final getIt = GetIt.instance;
Future<void> main() async{
  getIt.registerSingleton<ApiServices>(ApiServiceImplementation());

  getIt.registerSingleton<DashboardRepository>(RestApiRepository(apiServices: getIt()));
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MyApp());

}
final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => AuthBloc(const FlutterSecureStorage()),
        ),
        BlocProvider(
          create: (_) => DashBoardBloc(getIt()),
        ),
        BlocProvider(
          create: (_) => LoanBloc(getIt()),
        ),
      ],
      child:
      BlocListener<AuthBloc, AuthState>(
        listener: (context, state) {
          print("AUTH STATE => $state");
          if(state is AuthLoading){
            CircularProgressIndicator();
          }

          if (state is AuthUnauthenticated) {
            navigatorKey.currentState!.pushAndRemoveUntil(
              MaterialPageRoute(builder: (_) => LoginView()),
                  (route) => false,
            );
          }

          if (state is AuthOtpSent) {
            navigatorKey.currentState!.push(
              MaterialPageRoute(
                builder: (_) => OtpScreen(phoneNumber: state.phone),
              ),
            );
          }

          if (state is AuthAuthenticated) {
            navigatorKey.currentState!.pushAndRemoveUntil(
              MaterialPageRoute(builder: (_) => HomeScreen()),
                  (route) => false,
            );
          }
        },
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          navigatorKey: navigatorKey,

          title: 'Flutter Demo',
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          ),
          home: SplashScreen(),
        ),
      )

    );

  }
}


