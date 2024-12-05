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
