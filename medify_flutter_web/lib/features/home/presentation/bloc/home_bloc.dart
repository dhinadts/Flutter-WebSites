import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'auth_service.dart';
import 'home_event.dart';
import 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final AuthService _authService = AuthService();
  ConfirmationResult? _confirmationResult;

  HomeBloc() : super(const HomeInitial()) {
    on<LoadHome>(_onLoadHome);
    on<EmailLoginEvent>(_onEmailLogin);
    on<PhoneLoginEvent>(_onPhoneLogin);
    on<VerifyOtpEvent>(_onVerifyOtp);
    on<SignOutEvent>(_onSignOut);
  }

  void _onLoadHome(_, Emitter<HomeState> emit) {
    final user = _authService.currentUser;
    if (user != null) {
      emit(HomeAuthenticated(uid: user.uid, email: user.email));
    } else {
      emit(const HomeUnauthenticated());
    }
  }

  Future<void> _onEmailLogin(
    EmailLoginEvent event,
    Emitter<HomeState> emit,
  ) async {
    emit(const HomeLoading());
    try {
      final cred = await _authService.signInWithEmail(
        event.email,
        event.password,
      );
      emit(HomeAuthenticated(uid: cred.user!.uid, email: cred.user!.email));
    } catch (e) {
      emit(HomeError(e.toString()));
    }
  }

  Future<void> _onPhoneLogin(
    PhoneLoginEvent event,
    Emitter<HomeState> emit,
  ) async {
    emit(const HomeLoading());
    try {
      _confirmationResult = await _authService.sendOtpWeb(event.phoneNumber);
      emit(const OtpSentState()); // ✅ correct
    } catch (e) {
      emit(HomeError(e.toString()));
    }
  }

  Future<void> _onVerifyOtp(
    VerifyOtpEvent event,
    Emitter<HomeState> emit,
  ) async {
    emit(const HomeLoading());
    try {
      final cred = await _authService.verifyOtpWeb(
        confirmationResult: _confirmationResult!,
        smsCode: event.smsCode,
      );
      emit(HomeAuthenticated(uid: cred.user!.uid));
    } catch (_) {
      emit(const HomeError('Invalid OTP'));
    }
  }

  Future<void> _onSignOut(SignOutEvent event, Emitter<HomeState> emit) async {
    await _authService.signOut();
    emit(const HomeUnauthenticated());
  }
}
