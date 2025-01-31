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

final class SearchDataEvent extends SearchEvent {
  final String searchText;

  SearchDataEvent({required this.searchText});
}



