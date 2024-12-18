part of 'search_bloc.dart';

sealed class SearchEvent {
  const SearchEvent();
}

class SetFilterEvent extends SearchEvent {
  final String id;
  SetFilterEvent({required this.id});
}

class RemoveFilterEvent extends SearchEvent {
  RemoveFilterEvent();
}
