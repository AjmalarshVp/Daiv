import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'temple_event.dart';
part 'temple_state.dart';

class TempleBloc extends Bloc<TempleEvent, TempleState> {
  TempleBloc() : super(TempleInitial()) {}
}
