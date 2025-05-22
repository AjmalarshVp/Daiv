part of 'create_temple_bloc.dart';

sealed class CreateTempleEvent {
  const CreateTempleEvent();
}

class PickImageEvent extends CreateTempleEvent {
  PickImageEvent();
}

class PostNewDeity extends CreateTempleEvent {
  final String imagePath;
  final String nameOfDeity;

  PostNewDeity({
    required this.imagePath,
    required this.nameOfDeity,
  });
}

class GetAllDeity extends CreateTempleEvent {
  final bool isFirst;
  final bool? isALl;

  GetAllDeity({required this.isFirst, this.isALl = true});
}

class ConfigTemple extends CreateTempleEvent {
  final List<String> ids;

  ConfigTemple({required this.ids});
}

class SearchEvent extends CreateTempleEvent {
  final String query;

  SearchEvent({required this.query});
}

class Downloaded extends CreateTempleEvent {}

class Downloading extends CreateTempleEvent {
  Downloading({
    required String audioUrl,
    required String fileName,
    required int deityId,
    required String imageUrl,
    required List<String> imageList,
  });
}
