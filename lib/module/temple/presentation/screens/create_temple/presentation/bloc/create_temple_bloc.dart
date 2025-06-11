import 'dart:io';

import 'package:daiv/module/temple/domain/temple_repo.dart';
import 'package:daiv/module/temple/model/get_all_deity_model.dart';
import 'package:daiv/module/temple/model/local_temple.dart';
import 'package:daiv/module/temple/model/search_model.dart';
import 'package:daiv/module/temple/model/temple_config_model.dart';
import 'package:daiv/module/temple/presentation/usecase/hive_helper.dart';
import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';

part 'create_temple_event.dart';

part 'create_temple_state.dart';

class CreateTempleBloc extends Bloc<CreateTempleEvent, CreateTempleState> {
  late TempleRepo repository;

  CreateTempleBloc({required this.repository}) : super(CreateTempleInitial()) {
    on<PostNewDeity>(_postNewDeity);
    on<PickImageEvent>(_pickImageEvent);
    on<GetAllDeity>(_getAllDeity);
    on<ConfigTemple>(_configTemple);
    on<SearchEvent>(_searchEvent);
  }

  String downloadPercentageWithMessage = '';

  _postNewDeity(PostNewDeity event, Emitter<CreateTempleState> emit) async {
    var data = FormData.fromMap({
      "title": event.nameOfDeity,
      "languageCode": "en_US",
      "image": await MultipartFile.fromFile(event.imagePath),
    });

    try {
      bool result = await repository.postNewDeity(data);
      emit(DeityUploadState(uploaded: result));
    } catch (e) {
      emit(DeityUploadState(uploaded: false));
    }
  }

  _pickImageEvent(PickImageEvent event, Emitter<CreateTempleState> emit) async {
    try {
      final ImagePicker image = ImagePicker();
      final XFile? pickedImage =
          await image.pickImage(source: ImageSource.gallery);

      if (pickedImage != null) {
        emit(PickedImageState(imagePath: pickedImage.path));
      } else {
        // emit(HideIndicator());
      }
    } catch (e) {
      // emit(HideIndicator());
    }
  }

  _getAllDeity(GetAllDeity event, Emitter<CreateTempleState> emit) async {
    final List<String> selectedIndex = [];

    Future<(String, String)> downloadAndSaveFile(
      String audioUrl,
      String fileName,
      int deityId,
      String imageUrl,
      List<String> imageList,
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
      String audioPath = "${appDocDir.path}/$fileName";
      String mainImagePath = '${appDocDir.path}/$deityId.jpg';
      List<String> downloadedImagePaths = [];

      try {
        // Download audio file
        var response = await Dio().download(audioUrl, audioPath,
            onReceiveProgress: (received, total) {
          if (total <= 0) {
            // emit(DownloadingState(status: "Nothing"));
            return;
          }
          final percentage = (received / total * 100).toStringAsFixed(0);
          print('percentage: $percentage');
          // emit(DownloadingState(status: "Setting up Stotra $percentage%"));

          if (fileName.contains('beejMantra')) {
            downloadPercentageWithMessage =
                'Setting up Beej Mantra $percentage%';
          } else if (fileName.contains('stotra')) {
            // downloadPercentageWithMessage = 'Setting up Stotra $percentage%';
            // emit(DownloadingState(status: "Setting up Stotra $percentage%"));
          } else {
            downloadPercentageWithMessage = 'Creating your temple $percentage%';
            // emit(DownloadingState(status: 'Creating your temple $percentage%'));
          }
          // emit(DownloadingState(status: downloadPercentageWithMessage));
        });

        // Download main image
        var imageRes = await Dio().download(imageUrl, mainImagePath);

        // Download additional images
        for (int i = 0; i < imageList.length; i++) {
          final imageUrl = imageList[i];
          final localPath = '${appDocDir.path}/$deityId-extra-$i.jpg';
          final extraRes = await Dio().download(imageUrl, localPath);
          if (extraRes.statusCode == 200) {
            downloadedImagePaths.add(localPath);
          } else {
            print('Failed to download extra image: $imageUrl');
          }
        }

        if (response.statusCode == 200 && imageRes.statusCode == 200) {
          print("$fileName downloaded successfully!");
          print("downloadedImagePaths");
          print(downloadedImagePaths.length);
          print(downloadedImagePaths.first);
          print(downloadedImagePaths);
          LocalTemple newFile = LocalTemple(
            id: deityId,
            beejMantraPath: fileName.contains("beejMantra")
                ? audioPath
                : (existingFile?.beejMantraPath ?? ""),
            stotraPath: fileName.contains("stotra")
                ? audioPath
                : (existingFile?.stotraPath ?? ""),
            imagePath: mainImagePath,
            extraImagePaths: downloadedImagePaths,
          );
          await HiveHelper.saveFile(newFile);
          return (audioPath, mainImagePath);
        } else {
          throw Exception("Failed to download $fileName or image");
        }
      } catch (e) {
        print("Error downloading $fileName: $e");
        return ("", "");
      }
    }

    try {
      DeityModel deity = await repository.getAllDeities(event.isALl ?? true);

      List<Deity> userGod = [];

      for (var action in deity.data) {
        if (action.current) {
          userGod.add(action);
        }
      }
      if (event.isFirst) {
        for (var i in deity.data) {
          emit(DownloadingState(status: true));
          selectedIndex.addAll(deity.data.map((e) => e.parentId.toString()));
          await downloadAndSaveFile(
              i.beejMantraUrl,
              '${i.parentId}-beejMantra.mp3',
              i.parentId,
              i.parentDietyUrl,
              i.deityData);
          await downloadAndSaveFile(i.stotraUrl, '${i.parentId}-stotra.mp3',
              i.parentId, i.parentDietyUrl, i.deityData);
        }
      }

      if (deity.data.isNotEmpty) {
        emit(GetDeityState(allDeity: deity.data));
        emit(GetUserDeityState(allDeity: userGod));
        emit(DownloadingState(status: false));
      } else {
        emit(GetDeityState(allDeity: const []));
      }
    } catch (e) {
      emit(GetDeityState(allDeity: const []));
    }
  }

  _configTemple(ConfigTemple event, Emitter<CreateTempleState> emit) async {
    List<Configuration> configData = [];
    // for (int i = 0; i < event.ids.length; i++) {
    //   configData.add(
    //     Configuration(
    //       framePosition: i,
    //       dietyId: int.parse(
    //         event.ids[i],
    //       ),
    //     ),
    //   );
    // }
    List<int> intList = event.ids.map(int.parse).toList();

    bool done = await repository.postTempleConfig(intList);
    emit(TempleConfigured(
      isConfigured: done,
      // len: configData.length,
      // id: configData.first.dietyId,
    ));
  }

  _searchEvent(SearchEvent event, Emitter<CreateTempleState> emit) async {
    try {
      SearchModel data = await repository.search(event.query);
      emit(GetDeityState(allDeity: data.content));
    } catch (e) {
      emit(GetDeityState(allDeity: []));
    }
  }
}
