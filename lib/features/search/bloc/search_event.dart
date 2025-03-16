abstract class SearchEvent {
  const SearchEvent();
}

class SearchQueryChanged extends SearchEvent {
  final String query;

  const SearchQueryChanged(this.query);
}

class LoadInitialData extends SearchEvent {}

class AddRecentKeyword extends SearchEvent {
  final String keyword;

  const AddRecentKeyword(this.keyword);
}