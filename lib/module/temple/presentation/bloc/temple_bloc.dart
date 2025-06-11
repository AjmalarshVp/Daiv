import 'dart:async';
import 'dart:io';
import 'dart:math';
import 'package:daiv/core/local_storage/secure_storage.dart';
import 'package:daiv/module/pujari/presentation/screens/pujari_profile_screen.dart';
import 'package:daiv/module/temple/domain/temple_repo.dart';
import 'package:daiv/module/temple/model/arti_model.dart';
import 'package:daiv/module/temple/model/arti_search_model.dart';
import 'package:daiv/module/temple/model/get_configured_temple.dart';
import 'package:daiv/module/temple/model/local_temple.dart';
import 'package:daiv/module/temple/presentation/usecase/hive_helper.dart';
import 'package:daiv/utils/common_widgets/custom_lottie_animation.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/enums.dart';
import 'package:dio/dio.dart';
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
    on<PujaEvent>(_PerformPuja);
  }

  _flowerShowerEvent(FlowerShowerEvent event, Emitter<TempleState> emit) {
    emit(FlowerShowerState());
    // String flowerLeftAnimation = '';
    // String flowerRightAnimation = '';
    //
    // switch (event.assetName) {
    //   case AssetsPath.wRose:
    //     flowerLeftAnimation = LottieAnimation.wRoseLeft;
    //     flowerRightAnimation = LottieAnimation.wRoseRight;
    //
    //   case AssetsPath.hibiscus:
    //     flowerLeftAnimation = LottieAnimation.hibiscusLeft;
    //     flowerRightAnimation = LottieAnimation.hibiscusRight;
    //   // Example placeholder
    //   case AssetsPath.lotus:
    //     flowerLeftAnimation = LottieAnimation.lotusLeft;
    //     flowerRightAnimation = LottieAnimation.lotusRight;
    //
    //   case AssetsPath.rLily:
    //     flowerLeftAnimation = LottieAnimation.rLilyLeft;
    //     flowerRightAnimation = LottieAnimation.rLilyRight;
    //
    //   case AssetsPath.spring:
    //     flowerLeftAnimation = LottieAnimation.springLeft;
    //     flowerRightAnimation = LottieAnimation.springRight;
    //
    //   case AssetsPath.neriuem:
    //     flowerLeftAnimation = LottieAnimation.neriuemLeft;
    //     flowerRightAnimation = LottieAnimation.neriuemRight;
    //
    //   case AssetsPath.lavender:
    //     flowerLeftAnimation = LottieAnimation.lavenderLeft;
    //     flowerRightAnimation = LottieAnimation.lavenderRight;
    //
    //   case AssetsPath.rMari:
    //     flowerLeftAnimation = LottieAnimation.rMariLeft;
    //     flowerRightAnimation = LottieAnimation.rMariRight;
    //
    //   case AssetsPath.yMari:
    //     flowerLeftAnimation = LottieAnimation.yMariLeft;
    //     flowerRightAnimation = LottieAnimation.yMariRight;
    //
    //   case AssetsPath.wLily:
    //     flowerLeftAnimation = LottieAnimation.wLilyLeft;
    //     flowerRightAnimation = LottieAnimation.wLilyRight;
    //
    //   case AssetsPath.jasmine:
    //     flowerLeftAnimation = LottieAnimation.jasmineLeft;
    //     flowerRightAnimation = LottieAnimation.jasmineRight;
    //
    //   case AssetsPath.rRose:
    //     flowerLeftAnimation = LottieAnimation.rRoseLeft;
    //     flowerRightAnimation = LottieAnimation.rRoseRight;
    //
    //   default:
    //     flowerLeftAnimation = '';
    //     flowerRightAnimation = '';
    // }
    // if (flowerLeftAnimation != '' && flowerRightAnimation != '') {
    //   emit(FlowerShowerState(
    //       leftAssets: flowerLeftAnimation, rightAssets: flowerRightAnimation));
    // }
  }

  _getTempleGod(GetTempleGodEvent event, Emitter<TempleState> emit) async {
    try {
      List<LocalTemple> selectedData = HiveHelper.getSelectedFiles();
      // in here if the templeid is not null then check the templeid and if in selecteddata parentid is same like templeid then make that one in last of this list
      if (selectedData.isNotEmpty) {
        int? templeIdDate;
        print("Using stored selected data from Hive");
        String? templeId = await SecureStorage()
            .read(key: SecureStorageEnum.isLastTempleId.name);
        if (templeId != null && templeId.isNotEmpty) {
          templeIdDate = int.parse(templeId);
          print("..........StoretempleId......${templeIdDate}");
        }
        List<FrameDietyUrlMapList> deityList = selectedData
            .map((e) => FrameDietyUrlMapList(
                  parentId: e.id,
                  beejMantraId: e.id,
                  beejMantraUrl: e.beejMantraPath,
                  stotraUrl: e.stotraPath,
                  parentDietyUrl: e.imagePath,
                  deityData: e.extraImagePaths ?? [],
                  stotraId: e.id,
                  isCurrent: false,
                ))
            .toList();
        //
        // if (templeIdDate != null) {
        //   final matchingIndex =
        //       deityList.indexWhere((e) => e.parentId == templeIdDate);
        //   if (matchingIndex != -1) {
        //     final matchingItem = deityList.removeAt(matchingIndex);
        //     deityList.add(matchingItem);
        //   }
        //   print("........notNull............$matchingIndex");
        // }
        print(
            "Original deity list IDs: ${deityList.map((e) => e.parentId).toList()}");
        print(
            "Original deity list IDs: ${deityList.map((e) => e.parentId).toList()}");

        if (templeIdDate != null) {
          final matchingIndex =
              deityList.indexWhere((e) => e.parentId == templeIdDate);
          print("Matching index: $matchingIndex");

          if (matchingIndex != -1) {
            final matchingItem = deityList.removeAt(matchingIndex);
            print(
                "Moving item with parentId: ${matchingItem.parentId} to front");
            deityList.insert(0, matchingItem); // Move to start
          }
        }

        // if (templeIdDate != null) {
        //   final matchingIndex =
        //   deityList.indexWhere((e) => e.parentId == templeIdDate);
        //   print("Matching index: $matchingIndex");
        //
        //   if (matchingIndex != -1) {
        //     final matchingItem = deityList.removeAt(matchingIndex);
        //     print("Moving item with parentId: ${matchingItem.parentId} to end");
        //     deityList.add(matchingItem);
        //   }
        //
        //
        //
        //
        //
        // }

        print(
            "Final deity list IDs: ${deityList.map((e) => e.parentId).toList()}");

        emit(
          TempleGodState(
            gods: deityList,
          ),
        );

        // emit(
        //   TempleGodState(
        //     gods: selectedData
        //         .map((e) => FrameDietyUrlMapList(
        //               parentId: e.id,
        //               beejMantraId: e.id,
        //               beejMantraUrl: e.beejMantraPath,
        //               stotraUrl: e.stotraPath,
        //               parentDietyUrl: e.imagePath,
        //               deityData: e.extraImagePaths ?? [],
        //               stotraId: e.id,
        //               isCurrent: false,
        //             ))
        //         .toList(),
        //   ),
        // );
      } else {
        print("No stored data found. Fetching from API...");
        GetConfiguredTempleModel data = await repository.getConfiguredTemple();
        for (var item in data.frameDietyUrlMapList) {
          await downloadAndSaveFile(
              item.beejMantraUrl,
              '${item.parentId}-beejMantra.mp3',
              item.parentId,
              item.parentDietyUrl,
              item.deityData);
          await downloadAndSaveFile(
              item.stotraUrl,
              '${item.parentId}-stotra.mp3',
              item.parentId,
              item.parentDietyUrl,
              item.deityData);
        }
        emit(TempleGodState(gods: data.frameDietyUrlMapList));
      }
    } catch (e) {
      print("Error: $e");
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
    final dir = await getApplicationDocumentsDirectory();
    final files = dir.listSync();
    for (var file in files) {
      if (file is File && (file.path.endsWith('.jpg'))) {
        print('ond');
        return emit(TempleSelectedState(true));
      }
    }
    return emit(TempleSelectedState(false));
  }

  Future<(String, String)> downloadAndSaveFile(
    String audioUrl,
    String fileName,
    int deityId,
    String imageUrl,
    List<String> listOfImages,
  ) async {
    LocalTemple? existingFile = HiveHelper.getFileByDeityId(deityId);

    if (existingFile != null &&
        ((fileName.contains("beejMantra") &&
                existingFile.beejMantraPath.isNotEmpty) ||
            (fileName.contains("stotra") &&
                existingFile.stotraPath.isNotEmpty))) {
      print("$fileName already exists in Hive. Skipping download.");
      return fileName.contains("beejMantra")
          ? (existingFile.beejMantraPath, existingFile.imagePath)
          : (existingFile.stotraPath, existingFile.imagePath);
    }

    Directory appDocDir = await getApplicationDocumentsDirectory();
    String path = "${appDocDir.path}/$fileName";
    String imagePath = '${appDocDir.path}/$deityId.jpg';

    try {
      var response = await Dio().download(audioUrl, path);
      var imageRes = await Dio().download(imageUrl, imagePath);
      if (response.statusCode == 200 && imageRes.statusCode == 200) {
        print("$fileName downloaded successfully!");

        LocalTemple newFile = LocalTemple(
          id: deityId,
          beejMantraPath: fileName.contains("beejMantra")
              ? path
              : (existingFile?.beejMantraPath ?? ""),
          stotraPath: fileName.contains("stotra")
              ? path
              : (existingFile?.stotraPath ?? ""),
          imagePath: imagePath,
          extraImagePaths: imageList,
        );
        await HiveHelper.saveFile(newFile);

        return (path, imagePath);
      } else {
        throw Exception("Failed to download $fileName");
      }
    } catch (e) {
      print("Error downloading $fileName: $e");
      return ("", "");
    }
  }

  _PerformPuja(PujaEvent event, Emitter<TempleState> emit) async {
    try {
      bool model = await repository.userPerformPuja();
    } catch (e) {
      emit(AllArtiStata(songs: []));
    }
  }
}
