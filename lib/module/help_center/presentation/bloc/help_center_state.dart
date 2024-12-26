import 'package:daiv/module/help_center/data/model/faq_model.dart';

abstract class HelpCenterState {}

class HelpCenterInitialState extends HelpCenterState {}

class HelpCenterLoadingState extends HelpCenterState {}

// class  HelpCenterFaqLoadedState extends HelpCenterState {
//
//   final FaqModel faqs;
//
//   HelpCenterFaqLoadedState({required this.faqs});
// }

class HelpCenterFaqLoadedState extends HelpCenterState {
  final FaqModel faqs;
  final String query;
  final List<Content> filteredFaqs;

  HelpCenterFaqLoadedState({
    required this.faqs,
    this.query = '',
    this.filteredFaqs = const [],
  });
}

class HelpCenterFaqErrorLoadingState extends HelpCenterState {
  final String error;

  HelpCenterFaqErrorLoadingState({required this.error});
}
