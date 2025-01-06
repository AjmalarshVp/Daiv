import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'pujari_event.dart';
part 'pujari_state.dart';

class PujariBloc extends Bloc<PujariEvent, PujariState> {
  PujariBloc() : super(PujariInitial()) {
//
  }
}
