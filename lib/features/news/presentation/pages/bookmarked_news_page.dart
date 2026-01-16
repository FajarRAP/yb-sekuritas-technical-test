import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/router/routes_name.dart';
import '../../../../core/utils/extensions.dart';
import '../widgets/news_list_item.dart';
import 'news_page.dart';

class BookmarkedNewsPage extends StatelessWidget {
  const BookmarkedNewsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          const _AppBar(),
          // SliverPadding(
          //   padding: const .symmetric(horizontal: 16, vertical: 8),
          //   sliver: SliverList.separated(
          //     itemBuilder: (context, index) => NewsListItem(
          //       onTap: () =>
          //           context.pushNamed(Routes.newsDetail, extra: news[index]),
          //       news: news[index],
          //     ),
          //     separatorBuilder: (context, index) => const Gap(16),
          //     itemCount: news.length,
          //   ),
          // ),
        ],
      ),
    );
  }
}

class _AppBar extends StatelessWidget {
  const _AppBar();

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      expandedHeight: kToolbarHeight + 72.0,
      flexibleSpace: FlexibleSpaceBar(
        background: Container(
          alignment: .bottomCenter,
          padding: const .all(16),
          child: TextFormField(
            decoration: const InputDecoration(
              hintText: 'Search',
              prefixIcon: Icon(Icons.search),
            ),
          ),
        ),
      ),
      floating: true,
      pinned: true,
      snap: true,
      title: Text(
        'Bookmark',
        style: context.textTheme.headlineMedium?.copyWith(fontWeight: .w600),
      ),
    );
  }
}
