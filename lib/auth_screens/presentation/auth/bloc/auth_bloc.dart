import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final FlutterSecureStorage storage;
  AuthBloc(this.storage) : super(AuthInitial()){
    on<AppStarted>(_onAppStarted);
    on<PhoneNumberValidated>(_PhoneNumberValidated);
    on<PhoneSubmitted>(_onPhoneSubmitted);
    on<OtpVerified>(_onOtpVerified);
    on<LogOutStarted>(_logout);
  }

  Future<void> _onAppStarted(AppStarted event,Emitter<AuthState> mit)async{
    try{
      final phone = await storage.read(key: 'phone');
      final otp = await storage.read(key: 'otp');
      emit((phone != null && otp != null)?AuthAuthenticated() : AuthUnauthenticated());
    }catch(e){
      emit(AuthUnauthenticated());
    }
  }

  Future<void> _PhoneNumberValidated(PhoneNumberValidated event,Emitter<AuthState> mit)async{
    emit(AuthLoading());
    if(event.phone.length != 10 && !event.phone.contains("/^[(]{0,1}[0-9]{3}[)]{0,1}[-\s\.]{0,1}[0-9]{3}[-\s\.]{0,1}[0-9]{4}")){
      emit(AuthPhoneNumberInvalid('Please enter correct phone number'));
      print('nds');
    }
    else{
      emit(AuthPhoneNumberValidated(event.phone));
      print('nddcsmncjdss');
    }
  }
  Future<void> _onPhoneSubmitted(
      PhoneSubmitted event,
      Emitter<AuthState> emit,
      ) async {
    final phone = event.phone.trim();
    print('sbxhsdc');

    if (phone.length != 10 && !RegExp("/^[(]{0,1}[0-9]{3}[)]{0,1}[-\s\.]{0,1}[0-9]{3}[-\s\.]{0,1}[0-9]{4}").hasMatch(phone)) {
      print('sbxhsdc');

      emit(AuthPhoneNumberInvalid("Enter a valid phone number"));
      return;
    }

    emit(AuthLoading());

    // await AuthService.sendOtp(phone);

    emit(AuthOtpSent(phone));
    print('sdbsnbc');
  }

  Future<void> _onOtpVerified(OtpVerified event , Emitter<AuthState> emit)async{
    emit(AuthLoading());
    await storage.write(key: 'phone', value: event.phoneNumber);
    await storage.write(key: 'otp', value: event.otp);
    emit(AuthAuthenticated());
    print('fgsavcdgsa');
  }
Future<void> _logout(LogOutStarted event,Emitter<AuthState> emit)async{
     await storage.delete(key: 'phone');
     await storage.delete(key: 'otp');

}
}





