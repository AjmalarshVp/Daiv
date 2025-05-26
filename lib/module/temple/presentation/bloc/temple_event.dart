part of 'temple_bloc.dart';

sealed class TempleEvent {
  const TempleEvent();
}

class FlowerShowerEvent extends TempleEvent {
  final String assetName;
  FlowerShowerEvent({
    required this.assetName,
  });
}

class GetTempleGodEvent extends TempleEvent {
  GetTempleGodEvent();
}

class GetAllArtiSongEvent extends TempleEvent {
  GetAllArtiSongEvent();
}

class SearchArtiEvent extends TempleEvent {
  final String query;
  SearchArtiEvent({required this.query});
}

final class CheckIfMandirSelected extends TempleEvent{}

class PujaEvent extends TempleEvent {}
abstract class DownloadEvent {}

class StartDownload extends DownloadEvent {
  final String message;
  StartDownload(this.message);
}

class UpdateDownloadProgress extends DownloadEvent {
  final String message;
  UpdateDownloadProgress(this.message);
}

class CompleteDownload extends DownloadEvent {}

