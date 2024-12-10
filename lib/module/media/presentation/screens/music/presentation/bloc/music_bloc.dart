import 'package:daiv/module/media/presentation/screens/music/data/music_model.dart';
import 'package:daiv/module/media/presentation/screens/music/domain/gallery_repo.dart';
import 'package:equatable/equatable.dart';

import 'package:flutter_bloc/flutter_bloc.dart';

part 'music_event.dart';

part 'music_state.dart';

class MusicBloc extends Bloc<MusicEvent, MusicState> {
  late MusicRepository repository;
  List<Song> songs = [];

  MusicBloc({required this.repository}) : super(InitialState()) {
    on<CreateUserPlaylist>(_createUserPlaylist);
  }

  _createUserPlaylist(
      CreateUserPlaylist event, Emitter<MusicState> emit) async {
    try {} catch (e) {}
  }
}
