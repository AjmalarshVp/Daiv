part of 'main_tab_bloc.dart';

sealed class MainBlocState extends Equatable {
  @override
  List<Object> get props => [];
}

class MainTabInitialState extends MainBlocState {
  MainTabInitialState();
}

class RouteByDeepLinkState extends MainBlocState {
  final String path;
  final String extra;

  RouteByDeepLinkState({required this.path, required this.extra});
}
