part of 'temple_bloc.dart';

sealed class TempleState extends Equatable {
  @override
  List<Object> get props => [];
}

class TempleInitial extends TempleState {}

class TempleSingleGodState extends TempleState {
  TempleSingleGodState();
}

class TempleDoubleGodState extends TempleState {
  TempleDoubleGodState();
}

class TempleTripleGodState extends TempleState {
  TempleTripleGodState();
}

class TempleQuadrupleGodState extends TempleState {
  TempleQuadrupleGodState();
}

class TempleQuintupleGodState extends TempleState {
  TempleQuintupleGodState();
}

class FlowerShowerState extends TempleState {
  final String leftAssets;
  final String rightAssets;
  FlowerShowerState({
    required this.leftAssets,
    required this.rightAssets,
  });

  @override
  List<Object> get props => [leftAssets, rightAssets];
}
