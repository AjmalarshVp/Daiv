import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'search_event.dart';
part 'search_state.dart';

class SearchBloc extends Bloc<SearchEvent, SearchState> {
  String filterIndex = '';
  SearchBloc() : super(SearchInitial()) {
    on<SetFilterEvent>(_setFilterEvent);
    on<RemoveFilterEvent>(_removeFilterEvent);
  }
  _setFilterEvent(SetFilterEvent event, Emitter<SearchState> emit) {
    filterIndex = event.id;
    emit(SetFilterState(id: filterIndex));
  }

  _removeFilterEvent(RemoveFilterEvent event, Emitter<SearchState> emit) {
    filterIndex = '';
    emit(RemoveFilterState());
  }
}
