part of 'temple_bloc.dart';

sealed class TempleState extends Equatable {
  @override
  List<Object> get props => [];
}

class TempleInitial extends TempleState {}

class FlowerShowerState extends TempleState {
  // final String leftAssets;
  // final String rightAssets;

  FlowerShowerState(
    // required this.leftAssets,
    // required this.rightAssets,
  );

  @override
  List<Object> get props => [];
}

class TempleGodState extends TempleState {
  final List<FrameDietyUrlMapList> gods;

  TempleGodState({required this.gods});

  @override
  List<Object> get props => [Random().nextDouble()];
}

class AllArtiStata extends TempleState {
  final List<ArtiSong> songs;

  AllArtiStata({required this.songs});

  @override
  List<Object> get props => [songs];
}

final class TempleSelectedState extends TempleState {
  final bool isTempleSelected;

  TempleSelectedState(this.isTempleSelected);

  @override
  List<Object> get props => [isTempleSelected];
}

class DownloadState {
  final bool isDownloading;
  final String message;

  DownloadState({required this.isDownloading, required this.message});

  factory DownloadState.initial() => DownloadState(isDownloading: false, message: '');
}

