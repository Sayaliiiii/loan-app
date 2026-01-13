abstract class AuthEvent{}

class AppStarted extends AuthEvent{

}

class PhoneNumberValidated extends AuthEvent{
  final String phone;
  PhoneNumberValidated(this.phone);
}
class PhoneSubmitted extends AuthEvent {
  final String phone;
  PhoneSubmitted(this.phone);
}

class LoginSumbitted extends AuthEvent{}

class OtpVerified extends AuthEvent{
  final String otp;
  final String phoneNumber;

  OtpVerified(this.phoneNumber, {required this.otp});

}

class LogOutStarted extends AuthEvent{

}