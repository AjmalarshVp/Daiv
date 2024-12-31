

import 'dart:async';
import 'package:daiv/module/help_center/domain/i_help_center_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'help_center_event.dart';
import 'help_center_state.dart';

class HelpCenterBloc extends Bloc<HelpCenterEvent, HelpCenterState> {
  final IHelpCenterRepository _iHelpCenterRepository;

  HelpCenterBloc(this._iHelpCenterRepository)
      : super(HelpCenterInitialState()) {
    on<FetchFaq>(_fetchFaq);
    on<SearchFaq>(_searchFaq);
  }

  void _fetchFaq(FetchFaq event, Emitter<HelpCenterState> emit) async {
    try {
      emit(HelpCenterLoadingState());
      final response = await _iHelpCenterRepository.getFaqs();
      emit(HelpCenterFaqLoadedState(faqs: response, query: ''));
    } catch (e) {
      emit(HelpCenterFaqErrorLoadingState(error: e.toString()));
    }
  }

  void _searchFaq(SearchFaq event, Emitter<HelpCenterState> emit) async {
    try {
      if (state is HelpCenterFaqLoadedState) {
        final currentState = state as HelpCenterFaqLoadedState;
        final filteredFaqs = currentState.faqs.content
            .where((faq) =>
                faq.question
                    ?.toLowerCase()
                    .contains(event.query.toLowerCase()) ??
                false)
            .toList();
        emit(HelpCenterFaqLoadedState(
          faqs: currentState.faqs,
          query: event.query,
          filteredFaqs: filteredFaqs,
        ));
      }
    } catch (e) {
      emit(HelpCenterFaqErrorLoadingState(error: e.toString()));
    }
  }
}



class ReporAnIssueBloc extends Bloc<ReporAnIssueEvent, ReportAnIssueState> {
  final IReportAnIssueRepository repository;

  ReporAnIssueBloc(this.repository) : super(ReportAnIssueLoadingState()) {
    on<FetchReporAnIssue>(_onFetchRaisedIssues);
    on<SelectReporAnIssue>(_onSelectReportIssue);
    on<DeSelectReporAnIssue>(_onDeselectReportIssue);
  }

  Future<void> _onFetchRaisedIssues(FetchReporAnIssue event, Emitter<ReportAnIssueState> emit) async {
    emit(ReportAnIssueLoadingState());
    try {
      final issues = await repository.fetchRaisedIssues();
      emit(ReportAnIssueLoadedState(issues: issues, selectedIssueIds: {}));
    } catch (e) {
      emit(ReportAnIssueErrorState(e.toString()));
    }
  }

  void _onSelectReportIssue(SelectReporAnIssue event, Emitter<ReportAnIssueState> emit) {
    if (state is ReportAnIssueLoadedState) {
      final currentState = state as ReportAnIssueLoadedState;
      final updatedSelectedIds = Set<int>.from(currentState.selectedIssueIds)..add(event.issueId);
      emit(ReportAnIssueLoadedState(issues: currentState.issues, selectedIssueIds: updatedSelectedIds));
    }
  }

  void _onDeselectReportIssue(DeSelectReporAnIssue event, Emitter<ReportAnIssueState> emit) {
    if (state is ReportAnIssueLoadedState) {
      final currentState = state as ReportAnIssueLoadedState;
      final updatedSelectedIds = Set<int>.from(currentState.selectedIssueIds)..remove(event.issueId);
      emit(ReportAnIssueLoadedState(issues: currentState.issues, selectedIssueIds: updatedSelectedIds));
    }
  }
}





class SaveReportIssueBloc extends Bloc<SaveReportIssueEvent, SaveReportIssueState> {
  final ISaveReportIssueRepository repository;

  SaveReportIssueBloc(this.repository) : super(SaveReportIssueInitialState()) {
    on<SaveReportIssueRequest>(_onSaveReportIssueRequest);
  }

  Future<void> _onSaveReportIssueRequest(SaveReportIssueRequest event, Emitter<SaveReportIssueState> emit) async {
    emit(SaveReportIssueLoadingState());
    try {
      final success = await repository.saveReportIssue(event.saveReportIssue);
      if (success) {
        emit(SaveReportIssueSuccessState());
      } else {
        emit(SaveReportIssueErrorState('Failed to save report issue'));
      }
    } catch (e) {
      emit(SaveReportIssueErrorState(e.toString()));
    }
  }
}
