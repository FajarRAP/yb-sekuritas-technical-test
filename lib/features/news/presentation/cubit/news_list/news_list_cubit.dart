import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../../../../common/constants/app_constants.dart';
import '../../../../../core/domain/entities/paginate_entity.dart';
import '../../../../../core/errors/failure.dart';
import '../../../../../core/usecase/use_case.dart';
import '../../../domain/entities/news_entity.dart';
import '../../../domain/use_cases/fetch_news_use_case.dart';

part 'news_list_state.dart';

class NewsListCubit extends Cubit<NewsListState> {
  NewsListCubit({required FetchNewsUseCase fetchNewsUseCase})
    : _fetchNewsUseCase = fetchNewsUseCase,
      super(const NewsListState());

  final FetchNewsUseCase _fetchNewsUseCase;

  Future<void> fetchNews({String? search, String? category}) async {
    final effectiveSearch = search ?? '';
    final loweredCategory = category?.toLowerCase();
    final effectiveCategory =
        (loweredCategory == 'all' || loweredCategory == null)
        ? ''
        : loweredCategory;

    emit(
      state.copyWith(
        status: .inProgress,
        search: effectiveSearch,
        category: effectiveCategory,
        pagination: const PaginateEntity<NewsEntity>(),
      ),
    );

    final params = FetchNewsUseCaseParams(
      category: effectiveCategory,
      search: SearchParams(query: effectiveSearch),
      paginate: const PaginateParams(page: 1, limit: AppConstants.itemsPerPage),
    );
    final result = await _fetchNewsUseCase(params);

    result.fold(
      (failure) => emit(state.copyWith(status: .failure, failure: failure)),
      (news) => emit(
        state.copyWith(
          status: .success,
          pagination: state.pagination.copyWith(
            items: news,
            hasReachedMax: news.isEmpty,
          ),
        ),
      ),
    );
  }

  Future<void> fetchNewsPaginate() async {
    if (state.pagination.hasReachedMax || state.pagination.isPaginating) return;

    emit(
      state.copyWith(pagination: state.pagination.copyWith(isPaginating: true)),
    );

    final nextPage = state.pagination.currentPage + 1;
    final params = FetchNewsUseCaseParams(
      paginate: PaginateParams(
        page: nextPage,
        limit: AppConstants.itemsPerPage,
      ),
      search: SearchParams(query: state.search),
      category: state.category,
    );
    final result = await _fetchNewsUseCase(params);

    result.fold(
      (failure) => emit(
        state.copyWith(
          failure: failure,
          pagination: state.pagination.copyWith(isPaginating: false),
        ),
      ),
      (news) => emit(
        state.copyWith(
          pagination: state.pagination.copyWith(
            items: [...state.pagination.items, ...news],
            hasReachedMax: news.isEmpty,
            isPaginating: false,
            currentPage: nextPage,
          ),
        ),
      ),
    );
  }
}
