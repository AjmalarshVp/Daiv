part of 'main_tab_bloc.dart';

sealed class MainTabEvent extends Equatable {
  @override
  List<Object> get props => [];
}

class InitiateDeepLink extends MainTabEvent {
  InitiateDeepLink();
}
