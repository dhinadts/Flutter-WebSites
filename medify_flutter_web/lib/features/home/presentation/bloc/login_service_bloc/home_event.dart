abstract class HomeEvent {}

class LoadHome extends HomeEvent {}

class CheckAuthStatus extends HomeEvent {}

class LoggedIn extends HomeEvent {
  LoggedIn();
}


class EmailLoginEvent extends HomeEvent {
  final String email;
  final String password;

  EmailLoginEvent({required this.email, required this.password});
}

class PhoneLoginEvent extends HomeEvent {
  final String phoneNumber;

  PhoneLoginEvent({required this.phoneNumber});
}

class VerifyOtpEvent extends HomeEvent {
  final String smsCode;

  VerifyOtpEvent({required this.smsCode});
}

class SignOutEvent extends HomeEvent {}
