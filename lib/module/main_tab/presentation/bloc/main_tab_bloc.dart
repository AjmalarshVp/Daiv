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
      appLinks.uriLinkStream.listen((uri) async {
        if (uri.path.isNotEmpty && !uri.path.contains('link')) {
          switch (uri.path) {
            case Routes.profileScreen:
              {
                path = Routes.profileScreen;
                query = uri.queryParameters['token'] ?? '';
              }
              break;
            default:
              {
                path = uri.path;
              }
              break;
          }

          if (path.isNotEmpty) {
            emit(RouteByDeepLinkState(
              path: path,
              extra: query,
            ));
          }
        }
      });
    }
  }
}
