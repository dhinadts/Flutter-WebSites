import 'package:equatable/equatable.dart';

abstract class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object?> get props => [];
}

/// Initial
class HomeInitial extends HomeState {
  const HomeInitial();
}

/// Loading
class HomeLoading extends HomeState {
  const HomeLoading();
}

/// Authenticated
class HomeAuthenticated extends HomeState {
  final String uid;
  final String? email;

  const HomeAuthenticated({required this.uid, this.email});

  @override
  List<Object?> get props => [uid, email];
}

/// Not authenticated
class HomeUnauthenticated extends HomeState {
  const HomeUnauthenticated();
}

/// OTP sent (WEB)
class OtpSentState extends HomeState {
  const OtpSentState();
}

/// Error
class HomeError extends HomeState {
  final String message;

  const HomeError(this.message);

  @override
  List<Object?> get props => [message];
}
