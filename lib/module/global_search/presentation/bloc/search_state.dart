part of 'search_bloc.dart';

sealed class SearchState extends Equatable {
  @override
  List<Object> get props => [];
}

class SearchInitial extends SearchState {}

class SetFilterState extends SearchState {
  final String id;
  SetFilterState({required this.id});
}

class RemoveFilterState extends SearchState {
  RemoveFilterState();
}
