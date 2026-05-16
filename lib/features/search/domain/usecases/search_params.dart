class SearchPageParams {
  final String keyword;
  final int page;
  final int pageSize;

  SearchPageParams({required this.keyword, this.page = 1, this.pageSize = 10});
}
