import 'dart:async';
import 'dart:io';
import 'dart:math';

import 'package:daiv/module/temple/domain/temple_repo.dart';
import 'package:daiv/module/temple/model/arti_model.dart';
import 'package:daiv/module/temple/model/arti_search_model.dart';
import 'package:daiv/module/temple/model/get_configured_temple.dart';
import 'package:daiv/utils/common_widgets/custom_lottie_animation.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:path_provider/path_provider.dart';

part 'temple_event.dart';
part 'temple_state.dart';

class TempleBloc extends Bloc<TempleEvent, TempleState> {
  late TempleRepo repository;

  TempleBloc(this.repository) : super(TempleInitial()) {
    on<FlowerShowerEvent>(_flowerShowerEvent);
    on<GetTempleGodEvent>(_getTempleGod);
    on<GetAllArtiSongEvent>(_getAllArtiSongEvent);
    on<SearchArtiEvent>(_searchArtiEvent);
    on<CheckIfMandirSelected>(_checkIfMandirSelected);
  }

  _flowerShowerEvent(FlowerShowerEvent event, Emitter<TempleState> emit) {
    String flowerLeftAnimation = '';
    String flowerRightAnimation = '';

    switch (event.assetName) {
      case AssetsPath.wRose:
        flowerLeftAnimation = LottieAnimation.wRoseLeft;
        flowerRightAnimation = LottieAnimation.wRoseRight;

      case AssetsPath.hibiscus:
        flowerLeftAnimation = LottieAnimation.hibiscusLeft;
        flowerRightAnimation = LottieAnimation.hibiscusRight;
      // Example placeholder
      case AssetsPath.lotus:
        flowerLeftAnimation = LottieAnimation.lotusLeft;
        flowerRightAnimation = LottieAnimation.lotusRight;

      case AssetsPath.rLily:
        flowerLeftAnimation = LottieAnimation.rLilyLeft;
        flowerRightAnimation = LottieAnimation.rLilyRight;

      case AssetsPath.spring:
        flowerLeftAnimation = LottieAnimation.springLeft;
        flowerRightAnimation = LottieAnimation.springRight;

      case AssetsPath.neriuem:
        flowerLeftAnimation = LottieAnimation.neriuemLeft;
        flowerRightAnimation = LottieAnimation.neriuemRight;

      case AssetsPath.lavender:
        flowerLeftAnimation = LottieAnimation.lavenderLeft;
        flowerRightAnimation = LottieAnimation.lavenderRight;

      case AssetsPath.rMari:
        flowerLeftAnimation = LottieAnimation.rMariLeft;
        flowerRightAnimation = LottieAnimation.rMariRight;

      case AssetsPath.yMari:
        flowerLeftAnimation = LottieAnimation.yMariLeft;
        flowerRightAnimation = LottieAnimation.yMariRight;

      case AssetsPath.wLily:
        flowerLeftAnimation = LottieAnimation.wLilyLeft;
        flowerRightAnimation = LottieAnimation.wLilyRight;

      case AssetsPath.jasmine:
        flowerLeftAnimation = LottieAnimation.jasmineLeft;
        flowerRightAnimation = LottieAnimation.jasmineRight;

      case AssetsPath.rRose:
        flowerLeftAnimation = LottieAnimation.rRoseLeft;
        flowerRightAnimation = LottieAnimation.rRoseRight;

      default:
        flowerLeftAnimation = '';
        flowerRightAnimation = '';
    }
    if (flowerLeftAnimation != '' && flowerRightAnimation != '') {
      emit(FlowerShowerState(
          leftAssets: flowerLeftAnimation, rightAssets: flowerRightAnimation));
    }
  }

  _getTempleGod(GetTempleGodEvent event, Emitter<TempleState> emit) async {
    try {
      GetConfiguredTempleModel data = await repository.getConfiguredTemple();
      print('on event');
      print(data);
      emit(TempleGodState(
          gods: data.frameDietyUrlMapList,
          len: data.frameDietyUrlMapList.length));
    } catch (e) {
      //
    }
  }

  _getAllArtiSongEvent(
      GetAllArtiSongEvent event, Emitter<TempleState> emit) async {
    try {
      ArtiModel model = await repository.getAllArti();
      emit(AllArtiStata(songs: model.content));
    } catch (e) {
      emit(AllArtiStata(songs: []));
    }
  }

  _searchArtiEvent(SearchArtiEvent event, Emitter<TempleState> emit) async {
    try {
      ArtiSearchModel model = await repository.searchArti(event.query);
      emit(AllArtiStata(songs: model.content));
    } catch (e) {
      emit(AllArtiStata(songs: []));
    }
  }

  void _checkIfMandirSelected(
    CheckIfMandirSelected event,
    Emitter<TempleState> emit,
  ) async {
    print('on temple event');
    final dir = await getApplicationDocumentsDirectory();
    final files = dir.listSync();
    print('files are $files');
    for (var file in files) {
      if (file is File && (file.path.endsWith('.jpg'))) {
        print('ond');
        return emit(TempleSelectedState(true));
      }
    }
    return emit(TempleSelectedState(false));
  }
}
