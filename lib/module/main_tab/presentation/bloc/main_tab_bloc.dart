import 'dart:io';

import 'package:app_links/app_links.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'main_tab_event.dart';

part 'main_tab_state.dart';

class MainTabBloc extends Bloc<MainTabEvent, MainBlocState> {
  final AppLinks appLinks = AppLinks();
  String path = '';
  String query = '';

  MainTabBloc() : super(MainTabInitialState()) {
    on<InitiateDeepLink>(_initiateDeepLink);
  }

  _initiateDeepLink(InitiateDeepLink event, Emitter<MainBlocState> emit) {
    if (Platform.isAndroid) {
      if (event.data.path.isNotEmpty && !event.data.path.contains('link')) {
        switch (event.data.path) {
          case Routes.profileLandingPage:
            {
              path = Routes.profileLandingPage;
              query = event.data.queryParameters['token'] ?? '';
              print("...........deepLinkquery....$query");
              print("...........deepLinkquery....$query");
            }
            break;
          case 'reelScreen':
            {
              path = 'reelScreen';
              query = event.data.queryParameters['id'] ?? '';
            }
            break;
          default:
            {
              path = event.data.path;
            }
            break;
        }
        if (path.isNotEmpty) {
          emit(
            RouteByDeepLinkState(
              path: path,
              extra: query,
            ),
          );
        }
      }
    }
  }
}
