// import 'dart:async';
// import 'package:daiv/module/help_center/domain/i_help_center_repository.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'help_center_event.dart';
// import 'help_center_state.dart';
//
// class HelpCenterBloc extends Bloc<HelpCenterEvent, HelpCenterState> {
//   final IHelpCenterRepository _iHelpCenterRepository;
//   HelpCenterBloc(this._iHelpCenterRepository)
//       : super(HelpCenterInitialState()) {
//     on<FetchFaq>(_fetchFaq);
//   }
//
//   void _fetchFaq(FetchFaq event, Emitter<HelpCenterState> emit) async {
//     try {
//       emit(HelpCenterLoadingState());
//       final response = await _iHelpCenterRepository.getFaqs();
//       emit(HelpCenterFaqLoadedState(faqs: response));
//     } catch (e) {
//       emit(HelpCenterFaqErrorLoadingState(error: e.toString()));
//     }
//   }
// }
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
