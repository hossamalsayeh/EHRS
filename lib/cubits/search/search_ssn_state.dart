abstract class SearchSsnState {}

class SearchSsnEmpty extends SearchSsnState {}

class SearchSsnSet extends SearchSsnState {
  final String ssn;
  SearchSsnSet(this.ssn);
}