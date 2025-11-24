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

  final AudioPlayer _audioPlayer = AudioPlayer();
  late List<String> currentSongsUrl; // To store the current playlist URLs
  late Song currentSong;
  int songIndex = 0;
  final ValueNotifier<int> intStreamController = ValueNotifier<int>(0);

  // Internal constructor for the Singleton
  AudioPlayerService._internal() {

    _audioPlayer.currentIndexStream.listen((index) {
      if (index != null && index != songIndex) {
        songIndex = index;
        intStreamController.value = songIndex;
      }
    });
    _audioPlayer.playerStateStream.listen((playerState) {
      if (playerState.processingState == ProcessingState.completed) {
        debugPrint('Playback completed.');
      }
    });
  }

  // Play an audio file from the URL or Asset
  Future<void> playAudio(AudioArguments allSong) async {
    currentSongsUrl = allSong.songsUrl;
    songIndex = allSong.index;

    try {
      // 1. Create a playlist (ConcatenatingAudioSource) from the URLs
      final playlist = ConcatenatingAudioSource(
        children: currentSongsUrl
            .map((url) => AudioSource.uri(Uri.parse(url)))
            .toList(),
      );

      await _audioPlayer.setAudioSource(
        playlist,
        initialIndex: songIndex,
        initialPosition: Duration.zero,
      );

      _audioPlayer.play();
      intStreamController.value = songIndex;

    } catch (e) {
      debugPrint('${currentSongsUrl[allSong.index]}Error playing audio: $e');
    }
  }

  //  PlayTune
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
  Future<void> shuffleAudio(bool makeShuffle) async {
    await _audioPlayer.setShuffleModeEnabled(makeShuffle);
    if (makeShuffle) {
      await _audioPlayer.shuffle();
    }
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
    if (makeRepeat) {
      await _audioPlayer.setLoopMode(LoopMode.one);
    } else {
      await _audioPlayer.setLoopMode(LoopMode.off);
    }
  }

  // Seek to a specific position in the audio
  Future<void> seekTo(Duration position) async {
    await _audioPlayer.seek(position);
  }

  // Next song
  Future<void> nextSong() async {
    if (_audioPlayer.hasNext) {
      await _audioPlayer.seekToNext();
      if(!_audioPlayer.playing){
        _audioPlayer.play();
      }
    }
  }

  // Previous song
  Future<void> prevSong() async {
    if (_audioPlayer.hasPrevious) {
      await _audioPlayer.seekToPrevious();
      if(!_audioPlayer.playing){
        _audioPlayer.play();
      }
    }
  }

  addNextToQueue(String song) {
    int index = currentSongsUrl.indexWhere((element) => element == song);
    if (index == -1) {
      currentSongsUrl.insert(1, song);
    } else {
      String temp = currentSongsUrl[index];
      currentSongsUrl.removeAt(index);
      currentSongsUrl.insert(1, temp);
    }
    // A complete solution would use _audioPlayer.insert(1, AudioSource.uri(Uri.parse(song)));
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