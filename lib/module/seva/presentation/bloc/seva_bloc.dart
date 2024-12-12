import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'seva_event.dart';

part 'seva_state.dart';

class SevaBloc extends Bloc<SevaEvent, SevaState> {
  SevaBloc() : super(SevaInitial()) {
    on<ChangeButtonValue>(_onChangeButton);
  }

  _onChangeButton(ChangeButtonValue event, emit) {
    emit(ChangeButtonState(isChange: event.isChange));
  }
}
