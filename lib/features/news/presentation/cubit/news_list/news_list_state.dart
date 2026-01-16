part of 'news_list_cubit.dart';

enum NewsListStatus { initial, inProgress, success, failure }

class NewsListState extends Equatable {
  const NewsListState({
    this.status = .initial,
    this.pagination = const PaginateEntity<NewsEntity>(),
    this.search = '',
    this.category = '',
    this.failure,
  });

  // Status
  final NewsListStatus status;

  // State Properties
  final PaginateEntity<NewsEntity> pagination;
  final String search;
  final String category;

  // Failure
  final Failure? failure;

  bool get isEmpty => pagination.items.isEmpty;
  List<NewsEntity> get news => pagination.items;

  NewsListState copyWith({
    NewsListStatus? status,
    PaginateEntity<NewsEntity>? pagination,
    String? search,
    String? category,
    Failure? failure,
  }) {
    return NewsListState(
      status: status ?? this.status,
      pagination: pagination ?? this.pagination,
      search: search ?? this.search,
      category: category ?? this.category,
      failure: failure ?? this.failure,
    );
  }

  @override
  List<Object?> get props => [status, pagination, search, category, failure];
}
