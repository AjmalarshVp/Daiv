import 'package:daiv/module/temple/domain/temple_repo.dart';
import 'package:daiv/module/temple/model/get_all_deity_model.dart';
import 'package:daiv/module/temple/model/search_model.dart';
import 'package:daiv/module/temple/model/temple_config_model.dart';
import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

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
    try {
      DeityModel deity = await repository.getAllDeities();

      List<Deity> userGod = [];

      for (var action in deity.data) {
        if (action.current) {
          userGod.add(action);
        }
      }
      if (deity.data.isNotEmpty) {

        print("....God...ajmal");
        emit(GetDeityState(allDeity: deity.data));
        emit(GetUserDeityState(allDeity: userGod));
      } else {
        emit(GetDeityState(allDeity: const []));
      }
    } catch (e) {
      emit(GetDeityState(allDeity: const []));
    }
  }

  _configTemple(ConfigTemple event, Emitter<CreateTempleState> emit) async {
    List<Configuration> configData = [];
    for (int i = 0; i < event.ids.length; i++) {
      configData.add(
        Configuration(
          framePosition: i,
          dietyId: int.parse(
            event.ids[i],
          ),
        ),
      );
    }

    bool done = await repository
        .postTempleConfig(TempleConfig(frameDietyMapList: configData));
    emit(TempleConfigured(
      isConfigured: done,
      len: configData.length,
      id: configData.first.dietyId,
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
