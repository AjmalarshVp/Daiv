import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'seva_filter_event.dart';
part 'seva_filter_state.dart';

class SevaFilterBloc extends Bloc<SevaFilterEvent, SevaFilterState> {
  SevaFilterBloc() : super(SevaFilterInitial()) {
    on<SevaFilterEvent>((event, emit) {
      // TODO: implement event handler
    });
  }
}
