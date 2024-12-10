import 'dart:async';

import 'package:daiv/module/media/presentation/screens/music/data/music_model.dart';
import 'package:flutter/foundation.dart';
import 'package:just_audio/just_audio.dart';
import 'package:rxdart/rxdart.dart';


import '../module/media/presentation/screens/music/presentation/widgets/player_widget.dart';

class AudioPlayerService {
  static final AudioPlayerService _instance = AudioPlayerService._internal();

  factory AudioPlayerService() {
    return _instance;
  }

  // Internal constructor for the Singleton
  AudioPlayerService._internal();

  final AudioPlayer _audioPlayer = AudioPlayer();
  late List<Song> queue;
  late Song currentSong;
  int songIndex = 0;
  final ValueNotifier<int> intStreamController = ValueNotifier<int>(0);

  // Play an audio file from the URL or Asset
  Future<void> playAudio(List<Song> allSong, int index) async {
    queue = allSong;
    songIndex = index;
    try {
      await _audioPlayer
          .setUrl(queue[index].songUrl); // Use setAsset for local files
      _audioPlayer.play();
      intStreamController.value = 0;
    } catch (e) {
      debugPrint('${queue[index].songUrl}Error playing audio: $e');
    }
    _audioPlayer.playerStateStream.listen((playerState) {
      if (playerState.processingState == ProcessingState.completed) {
        nextSong();
      }
    });
  }

  // Pause the audio
  Future<void> pauseAudio() async {
    await _audioPlayer.pause();
  }

  // Resume the audio
  Future<void> resumeAudio() async {
    await _audioPlayer.play();
  }

  // Stop the audio
  Future<void> stopAudio() async {
    await _audioPlayer.stop();
  }

  // Seek to a specific position in the audio
  Future<void> seekTo(Duration position) async {
    await _audioPlayer.seek(position);
  }

  Future<void> nextSong() async {
    stopAudio();

    if (songIndex < queue.length - 1) {
      songIndex++;

      playAudio(queue, songIndex);
      intStreamController.value = songIndex;
    }
  }

  Future<void> prevSong() async {
    stopAudio();

    if (songIndex > 0) {
      songIndex--;

      playAudio(queue, songIndex);
      intStreamController.value = songIndex;
    }
  }

  addNextToQueue(Song song) {
    int index = queue.indexWhere((element) => element.id == song.id);
    if (index == -1) {
      queue.insert(1, song);
    } else {
      Song temp = queue[index];
      queue.removeAt(index);
      queue.insert(1, temp);
    }
  }


  Stream<PositionData> get positionDataStream =>
      Rx.combineLatest3<Duration, Duration, Duration?, PositionData>(
          _audioPlayer.positionStream,
          _audioPlayer.bufferedPositionStream,
          _audioPlayer.durationStream,
              (position, bufferedPosition, duration) => PositionData(
              position, bufferedPosition, duration ?? Duration.zero));
  // Get the current playback position
  Stream<Duration> get positionStream => _audioPlayer.positionStream;

  // Get the total duration of the current track
  Duration? get totalDuration => _audioPlayer.duration;

  // Check if the audio is playing
  bool get isPlaying => _audioPlayer.playing;





  // Dispose of the audio player (optional if you want to clean it up)
  void dispose() {
    _audioPlayer.dispose();
    intStreamController.dispose();
  }
}
