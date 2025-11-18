import 'dart:async';
import 'dart:io';

import 'package:daiv/module/media/presentation/screens/music/data/music_model.dart';
import 'package:daiv/module/media/presentation/screens/music/presentation/widgets/player_widget.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:just_audio/just_audio.dart';
import 'package:path_provider/path_provider.dart';
import 'package:rxdart/rxdart.dart';

class AudioPlayerService {
  static final AudioPlayerService _instance = AudioPlayerService._internal();

  factory AudioPlayerService() {
    return _instance;
  }

  // Internal constructor for the Singleton
  AudioPlayerService._internal();

  final AudioPlayer _audioPlayer = AudioPlayer();
  bool isRepeat = false;
  late AudioArguments queue;
  late Song currentSong;
  int songIndex = 0;
  final ValueNotifier<int> intStreamController = ValueNotifier<int>(0);

  // Play an audio file from the URL or Asset
  Future<void> playAudio(AudioArguments allSong) async {
    queue = allSong;
    songIndex = allSong.index;
    try {
      _audioPlayer.setUrl(
          queue.songsUrl[allSong.index]); // Use setAsset for local files

      _audioPlayer.play();

      intStreamController.value = 0;
    } catch (e) {
      debugPrint('${queue.songsUrl[allSong.index]}Error playing audio: $e');
    }
    _audioPlayer.playerStateStream.listen((playerState) {
      if (playerState.processingState == ProcessingState.completed &&
          playerState.processingState != ProcessingState.loading &&
          playerState.processingState != ProcessingState.ready) {
        allSong.onDone?.call();
        if (isRepeat) {
          allSong.onEnd?.call(queue.index);

          playAudio(queue);
        } else {
          if (songIndex < queue.songsUrl.length - 1) {
            allSong.onEnd?.call(songIndex + 1);

            playAudio(
              AudioArguments(songsUrl: queue.songsUrl, index: songIndex + 1),
            );
          }
        }
      }
    });
  }

  Future<void> playTune(String assetPath) async {
    try {
      final data = await rootBundle.load(assetPath);
      final dir = await getTemporaryDirectory();
      final file = File('${dir.path}/${assetPath.split('/').last}');
      await file.writeAsBytes(data.buffer.asUint8List());

      await _audioPlayer.setFilePath(file.path); // Use setAsset for local files
      _audioPlayer.play();
    } catch (e) {
      debugPrint('Error playing audio: $e');
    }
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

  // Shuffle the audio
  Future<void> shuffleAudio() async {
    queue.songsUrl.shuffle();
  }

  // Mute the audio
  Future<void> muteAudio() async {
    await _audioPlayer.setVolume(0.0);
  }

  // Mute the audio
  Future<void> unMuteAudio() async {
    await _audioPlayer.setVolume(1.0);
  }

  // repeat the audio
  Future<void> repeatAudio(bool makeRepeat) async {
    isRepeat = makeRepeat;
  }

  // Seek to a specific position in the audio
  Future<void> seekTo(Duration position) async {
    await _audioPlayer.seek(position);
  }

  Future<void> nextSong() async {
    stopAudio();

    if (songIndex < queue.songsUrl.length - 1) {
      songIndex++;
      print('|-------------------------------------------------------|');
      print(
          '|-------------      min      $songIndex           ------------------|');
      print('|-------------------------------------------------------|');
      playAudio(
        AudioArguments(songsUrl: queue.songsUrl, index: songIndex),
      );
      intStreamController.value = songIndex;
    }
  }

  Future<void> prevSong() async {
    stopAudio();

    if (songIndex > 0) {
      songIndex--;

      playAudio(
        AudioArguments(songsUrl: queue.songsUrl, index: songIndex),
      );
      intStreamController.value = songIndex;
    }
  }

  addNextToQueue(String song) {
    int index = queue.songsUrl.indexWhere((element) => element == song);
    if (index == -1) {
      queue.songsUrl.insert(1, song);
    } else {
      String temp = queue.songsUrl[index];
      queue.songsUrl.removeAt(index);
      queue.songsUrl.insert(1, temp);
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

class AudioArguments {
  final List<String> songsUrl;
  final int index;
  final Function(int index)? onEnd;
  final Function()? onDone;

  AudioArguments({
    required this.songsUrl,
    this.index = 0,
    this.onEnd,
    this.onDone,
  });
}
