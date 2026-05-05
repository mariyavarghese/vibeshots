import 'auth_state.dart';

abstract class AuthEvent {}

class LoginEvent extends AuthEvent {
  final String email;
  final String password;

  LoginEvent(this.email, this.password);
}

class SendOtpEvent extends AuthEvent {
  final String phone;

  SendOtpEvent(this.phone);
}

class OtpSent extends AuthState {
  final String phone;

  OtpSent(this.phone);
}