abstract class HelpCenterEvent {}

class FetchFaq extends HelpCenterEvent {}

class SearchFaq extends HelpCenterEvent {
  final String query;
  SearchFaq(this.query);
}
