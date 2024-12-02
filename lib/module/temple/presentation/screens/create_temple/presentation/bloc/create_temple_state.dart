part of 'create_temple_bloc.dart';

sealed class CreateTempleState extends Equatable {
  @override
  List<Object> get props => [];
}

class CreateTempleInitial extends CreateTempleState {}

class PickedImageState extends CreateTempleState {
  final String imagePath;
  PickedImageState({required this.imagePath});
}
