// import 'package:daiv/module/help_center/data/model/faq_model.dart';
//
// import '../../data/model/report_issue_model.dart';
//
// abstract class HelpCenterState {}
//
// class HelpCenterInitialState extends HelpCenterState {}
//
// class HelpCenterLoadingState extends HelpCenterState {}
//
// // class  HelpCenterFaqLoadedState extends HelpCenterState {
// //
// //   final FaqModel faqs;
// //
// //   HelpCenterFaqLoadedState({required this.faqs});
// // }
//
// class HelpCenterFaqLoadedState extends HelpCenterState {
//   final FaqModel faqs;
//   final String query;
//   final List<Content> filteredFaqs;
//
//   HelpCenterFaqLoadedState({
//     required this.faqs,
//     this.query = '',
//     this.filteredFaqs = const [],
//   });
// }
//
// class HelpCenterFaqErrorLoadingState extends HelpCenterState {
//   final String error;
//
//   HelpCenterFaqErrorLoadingState({required this.error});
// }
//
//
//
//
// abstract class ReportAnIssueState {}
//
// class ReportAnIssueLoadingState extends ReportAnIssueState {}
//
// class ReportAnIssueLoadedState extends ReportAnIssueState {
//   final List<ReportAnIssueModel> issues;
//   final Set<int> selectedIssueIds;
//
//   ReportAnIssueLoadedState({required this.issues, required this.selectedIssueIds});
// }
//
// class ReportAnIssueErrorState extends ReportAnIssueState {
//   final String message;
//
//   ReportAnIssueErrorState(this.message);
// }
//
//
// abstract class SaveReportIssueState {}
//
// class SaveReportIssueInitialState extends SaveReportIssueState {}
//
// class SaveReportIssueLoadingState extends SaveReportIssueState {}
//
// class SaveReportIssueSuccessState extends SaveReportIssueState {}
//
// class SaveReportIssueErrorState extends SaveReportIssueState {
//   final String message;
//
//   SaveReportIssueErrorState(this.message);
// }
//

// help_center_state.dart
// HelpCenter States
import 'dart:math';

import 'package:equatable/equatable.dart';

import '../../data/model/faq_model.dart';
import '../../data/model/report_issue_model.dart';

abstract class HelpCenterState extends Equatable {
  const HelpCenterState();

  @override
  List<Object> get props => [];
}

class HelpCenterInitialState extends HelpCenterState {}

class HelpCenterLoadingState extends HelpCenterState {}

class HelpCenterFaqLoadedState extends HelpCenterState {
  final FaqModel faqs;
  final String query;
  final List<Content> filteredFaqs;

  HelpCenterFaqLoadedState({
    required this.faqs,
    required this.query,
    required this.filteredFaqs,
  });
}

class HelpCenterFaqErrorLoadingState extends HelpCenterState {
  final String error;

  HelpCenterFaqErrorLoadingState({required this.error});
}

// ReportAnIssue States (now extending HelpCenterState)
class ReportAnIssueLoadingState extends HelpCenterState {}

class ReportAnIssueLoadedState extends HelpCenterState {
  final List<ReportAnIssueModel> issues;
  final Set<int> selectedIssueIds;

  ReportAnIssueLoadedState({
    required this.issues,
    required this.selectedIssueIds,
  });
}

class ReportAnIssueErrorState extends HelpCenterState {
  final String error;

  ReportAnIssueErrorState({required this.error});
}

class SaveReportIssueInitialState extends HelpCenterState {}

class SaveReportIssueSuccessState extends HelpCenterState {
  const SaveReportIssueSuccessState();

  @override
  List<Object> get props => [Random().nextDouble()];
}

class SaveReportIssueErrorState extends HelpCenterState {
  final String error;

  const SaveReportIssueErrorState({required this.error});

  @override
  List<Object> get props => [Random().nextDouble()];
}
