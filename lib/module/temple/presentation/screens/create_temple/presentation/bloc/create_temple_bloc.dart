import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

part 'create_temple_event.dart';
part 'create_temple_state.dart';

class CreateTempleBloc extends Bloc<CreateTempleEvent, CreateTempleState> {
  CreateTempleBloc() : super(CreateTempleInitial()) {
    on<PickImageEvent>(_pickImageEvent);
  }
  _pickImageEvent(PickImageEvent event, Emitter<CreateTempleState> emit) async {
    print('|-------------------------------------------------------|');
    print('|-------------            1           ------------------|');
    print('|-------------------------------------------------------|');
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
}
