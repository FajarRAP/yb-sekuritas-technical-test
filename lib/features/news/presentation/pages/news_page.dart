import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

import '../../../../common/constants/app_constants.dart';
import '../../../../core/errors/failure.dart';
import '../../../../core/presentation/widgets/loading_indicator.dart';
import '../../../../core/presentation/widgets/pagination_listener.dart';
import '../../../../core/presentation/widgets/render_error.dart';
import '../../../../core/router/routes_name.dart';
import '../../../../core/utils/debouncer.dart';
import '../../../../core/utils/extensions.dart';
import '../../domain/entities/news_entity.dart';
import '../cubit/news_list/news_list_cubit.dart';
import '../widgets/news_list_item.dart';

class NewsPage extends StatefulWidget {
  const NewsPage({super.key});

  @override
  State<NewsPage> createState() => _NewsPageState();
}

class _NewsPageState extends State<NewsPage> {
  @override
  void initState() {
    super.initState();
    context.read<NewsListCubit>().fetchNews();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: AppConstants.newsCategories.length,
      child: Scaffold(
        body: SafeArea(
          child: PaginationListener(
            onPaginate: context.read<NewsListCubit>().fetchNewsPaginate,
            child: RefreshIndicator(
              onRefresh: context.read<NewsListCubit>().fetchNews,
              child: CustomScrollView(
                slivers: [
                  const _AppBar(),
                  BlocBuilder<NewsListCubit, NewsListState>(
                    builder: (context, state) {
                      return switch (state.status) {
                        .inProgress => const _LoadingWidget(),
                        .success when state.isEmpty => const _EmptyWidget(),
                        .success => _SuccessWidget(news: state.news),
                        .failure => _ErrorWidget(failure: state.failure),
                        _ => const SliverToBoxAdapter(),
                      };
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _AppBar extends StatefulWidget {
  const _AppBar();

  @override
  State<_AppBar> createState() => __AppBarState();
}

class __AppBarState extends State<_AppBar> {
  late final Debouncer _debouncer;
  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
    _debouncer = Debouncer(delay: const Duration(milliseconds: 500));
  }

  @override
  void dispose() {
    _searchController.dispose();
    _debouncer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<NewsListCubit, NewsListState>(
      listener: (context, state) {
        if (state.search.isEmpty) {
          _searchController.clear();
        }
      },
      child: SliverAppBar(
        pinned: true,
        floating: true,
        snap: true,
        elevation: 0,
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        title: TextFormField(
          onChanged: (value) => _debouncer.run(
            () => context.read<NewsListCubit>().fetchNews(search: value),
          ),
          controller: _searchController,
          decoration: const InputDecoration(
            hintText: 'Search',
            prefixIcon: Icon(Icons.search),
          ),
        ),
        bottom: TabBar(
          onTap: (index) => context.read<NewsListCubit>().fetchNews(
            category: AppConstants.newsCategories[index],
          ),
          isScrollable: true,
          tabAlignment: .start,
          indicatorColor: context.colorScheme.primary,
          unselectedLabelColor: Colors.grey,
          dividerColor: Colors.transparent,
          tabs: AppConstants.newsCategories
              .map((category) => Tab(text: category))
              .toList(),
        ),
      ),
    );
  }
}

class _LoadingWidget extends StatelessWidget {
  const _LoadingWidget();

  @override
  Widget build(BuildContext context) {
    return const SliverFillRemaining(
      hasScrollBody: false,
      child: LoadingIndicator(),
    );
  }
}

class _EmptyWidget extends StatelessWidget {
  const _EmptyWidget();

  @override
  Widget build(BuildContext context) {
    return const SliverFillRemaining(
      hasScrollBody: false,
      child: RenderError(message: 'No news available'),
    );
  }
}

class _ErrorWidget extends StatelessWidget {
  const _ErrorWidget({this.failure});

  final Failure? failure;

  @override
  Widget build(BuildContext context) {
    return SliverFillRemaining(
      hasScrollBody: false,
      child: RenderError(failure: failure),
    );
  }
}

class _SuccessWidget extends StatelessWidget {
  const _SuccessWidget({required this.news});

  final List<NewsEntity> news;

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: const EdgeInsets.all(16),
      sliver: SliverList.separated(
        itemBuilder: (context, index) => NewsListItem(
          onTap: () => context.pushNamed(Routes.newsDetail, extra: news[index]),
          news: news[index],
        ),
        separatorBuilder: (context, index) => const Gap(16),
        itemCount: news.length,
      ),
    );
  }
}
