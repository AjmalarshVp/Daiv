part of 'splash_bloc.dart';

sealed class SplashState extends Equatable {
  @override
  List<Object> get props => [];
}

class InitialState extends SplashState {}

class SessionActive extends SplashState {
  SessionActive();
}

class NoActiveSession extends SplashState {}
