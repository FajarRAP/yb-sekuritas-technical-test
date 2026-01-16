import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

import '../../../../common/constants/app_constants.dart';
import '../../../../core/router/routes_name.dart';
import '../../../../core/utils/extensions.dart';
import '../../domain/entities/news_entity.dart';
import '../widgets/news_list_item.dart';

final news = [
  NewsEntity(
    source: 'CNBC',
    author: 'Sean Conlon, Pia Singh',
    title:
        'S&P 500 falls 1%, under pressure by tech; Bank of America, Wells Fargo slip after earnings: Live updates - CNBC',
    description:
        'Traders digested a fresh batch of earnings and monitored geopolitical developments.',
    content:
        'Stocks moved lower on Wednesday for a second day, pulling back further from record levels, as traders digested a fresh batch of earnings and monitored geopolitical developments.\r\nThe S&amp;P 500 trad… [+3090 chars]',
    thumbnailUrl:
        'https://image.cnbcfm.com/api/v1/image/108252327-1768403887258-gettyimages-2255649610-AFP_92NV42P.jpeg?v=1768403977&w=1920&h=1080',
    url: 'https://www.cnbc.com/2026/01/13/stock-market-today-live-updates.html',
    publishedAt: DateTime.parse('2026-01-14T17:41:00Z'),
  ),
];

class NewsPage extends StatelessWidget {
  const NewsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: AppConstants.newsCategories.length,
      child: Scaffold(
        body: SafeArea(
          child: NestedScrollView(
            headerSliverBuilder: (context, innerBoxIsScrolled) => [
              SliverAppBar(
                pinned: true,
                floating: true,
                snap: true,
                elevation: 0,
                backgroundColor: Colors.white,
                surfaceTintColor: Colors.white,
                title: TextFormField(
                  decoration: const InputDecoration(
                    hintText: 'Search',
                    prefixIcon: Icon(Icons.search),
                  ),
                ),
                bottom: TabBar(
                  onTap: (index) {},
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
            ],
            body: ListView.separated(
              padding: const .all(16),
              itemCount: news.length,
              separatorBuilder: (context, index) => const Gap(16),
              itemBuilder: (context, index) => NewsListItem(
                onTap: () =>
                    context.pushNamed(Routes.newsDetail, extra: news[index]),
                news: news[index],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
