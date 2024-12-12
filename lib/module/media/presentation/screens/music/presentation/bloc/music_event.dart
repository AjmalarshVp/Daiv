part of 'music_bloc.dart';

sealed class MusicEvent {
  MusicEvent();
}

class CreateUserPlaylist extends MusicEvent {
  CreateUserPlaylist({required this.playlistName});

  final String playlistName;
}