
import 'package:equatable/equatable.dart';

abstract class AuthState extends Equatable{
  @override
  // TODO: implement props
  List<Object?> get props => [];

}


class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}

class AuthPhoneNumberValidated extends AuthState{
  final String phone;
  AuthPhoneNumberValidated(this.phone);
}
class AuthPhoneNumberInvalid extends AuthState{
  final String message;
  AuthPhoneNumberInvalid(this.message);
}

class AuthUnauthenticated extends AuthState {}

class AuthAuthenticated extends AuthState {}

class AuthOtpSent extends AuthState {
  final String phone;
  AuthOtpSent(this.phone);

  @override
  List<Object?> get props => [phone];
}