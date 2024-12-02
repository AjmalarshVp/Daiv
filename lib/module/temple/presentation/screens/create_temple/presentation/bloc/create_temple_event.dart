part of 'create_temple_bloc.dart';

sealed class CreateTempleEvent {
  const CreateTempleEvent();
}

class PickImageEvent extends CreateTempleEvent {
  PickImageEvent();
}
