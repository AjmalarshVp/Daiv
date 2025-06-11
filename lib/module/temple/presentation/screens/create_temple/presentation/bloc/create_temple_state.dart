part of 'create_temple_bloc.dart';

sealed class CreateTempleState extends Equatable {
  @override
  List<Object> get props => [];
}

class CreateTempleInitial extends CreateTempleState {}

class DeityUploadState extends CreateTempleState {
  final bool uploaded;

  DeityUploadState({required this.uploaded});
}

class PickedImageState extends CreateTempleState {
  final String imagePath;

  PickedImageState({required this.imagePath});
}

class GetDeityState extends CreateTempleState {
  final List<Deity> allDeity;

  GetDeityState({required this.allDeity});

  @override
  List<Object> get props => [allDeity];
}

class GetUserDeityState extends CreateTempleState {
  final List<Deity> allDeity;

  GetUserDeityState({required this.allDeity});

  @override
  List<Object> get props => [allDeity];
}

class TempleConfigured extends CreateTempleState {
   final bool isConfigured;
  // final int len;
  // final int id;

  TempleConfigured({
    required this.isConfigured,
    // required this.len,
    // required this.id,
  });

  @override
  List<Object> get props => [];
}

class DownloadingState extends CreateTempleState {
  final bool status;

  DownloadingState({required this.status});
}
