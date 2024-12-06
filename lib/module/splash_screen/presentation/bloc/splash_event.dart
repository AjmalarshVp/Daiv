part of 'splash_bloc.dart';

sealed class SplashEvent {
  const SplashEvent();
}

class CheckActiveSession extends SplashEvent {}
