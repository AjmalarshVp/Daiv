// import 'package:bloc/bloc.dart';
// import 'package:meta/meta.dart';
//
// part 'seva_event.dart';
//
// part 'seva_state.dart';
//
// class SevaBloc extends Bloc<SevaEvent, SevaState> {
//   SevaBloc() : super(SevaInitial()) {
//     on<ChangeButtonValue>(_onChangeButton);
//     on<ProceedButton>(_onProceedButton);
//   }
//
//   _onChangeButton(ChangeButtonValue event, emit) {
//     emit(ChangeButtonState(isChange: event.isChange));
//   }
//
//   _onProceedButton(ProceedButton event, emit) {
//     emit(ProceedButtonState(isChange: event.isChange));
//   }
// }

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'seva_event.dart';

part 'seva_state.dart';

class SevaBloc extends Bloc<SevaEvent, SevaState> {
  static final SevaBloc _instance = SevaBloc._internal();

  SevaBloc._internal() : super(SevaInitial()) {
    on<ChangeButtonValue>(_onChangeButton);
    on<ProceedButton>(_onProceedButton);
  }

  factory SevaBloc() {
    return _instance;
  }

  _onChangeButton(ChangeButtonValue event, emit) {
    emit(ChangeButtonState(isChange: event.isChange));
  }

  _onProceedButton(ProceedButton event, emit) {
    emit(ProceedButtonState(isChange: event.isChange, amount: event.amount));
  }
}
