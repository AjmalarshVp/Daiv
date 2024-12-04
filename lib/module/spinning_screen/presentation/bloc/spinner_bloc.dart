import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'spinner_event.dart';

part 'spinner_state.dart';

class SpinnerBloc extends Bloc<SpinnerEvent, SpinnerState> {
  SpinnerBloc() : super(SpinnerInitial()) {
    on<SpinnerStartEvent>(spinner);
  }

  spinner(SpinnerStartEvent event, emit) {
    print(".........Ajmal....bloc.........${event.value}");
    emit(SpinnerValueState(value: event.value));
    print(".........Ajmal....bloc....Done.....${event.value}");
  }
}
