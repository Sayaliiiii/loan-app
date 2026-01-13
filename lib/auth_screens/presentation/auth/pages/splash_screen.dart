
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/images/images.dart';
import '../bloc/auth_bloc.dart' show AuthBloc;
import '../bloc/auth_event.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin{
  late AnimationController _animationController;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  _animationController = AnimationController(vsync: this,duration: Duration(seconds: 2))..forward();
  
  Future.delayed(Duration(seconds: 3),(){
    context.read<AuthBloc>().add(AppStarted());
  });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: FadeTransition(
        opacity: _animationController,
        child: ScaleTransition(
          scale: Tween(begin: 0.6, end: 1.0).animate(
            CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
          ),
          child: Image.asset(Images.logo)
        ),
      )
      ),

    );
  }
}
