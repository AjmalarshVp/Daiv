part of 'create_temple_bloc.dart';

sealed class CreateTempleEvent {
  const CreateTempleEvent();
}

class PickImageEvent extends CreateTempleEvent {
  PickImageEvent();
}

class GetAllDeity extends CreateTempleEvent {
  GetAllDeity();
}

class ConfigTemple extends CreateTempleEvent {
  final List<String> ids;
  ConfigTemple({required this.ids});
}

class SearchEvent extends CreateTempleEvent {
  final String query;
  SearchEvent({required this.query});
}
