import 'package:yb_sekuritas_technical_test/core/usecase/use_case.dart';
import 'package:yb_sekuritas_technical_test/features/news/data/models/news_model.dart';
import 'package:yb_sekuritas_technical_test/features/news/domain/entities/news_entity.dart';
import 'package:yb_sekuritas_technical_test/features/news/domain/use_cases/fetch_news_use_case.dart';

final tNewsEntity = NewsEntity(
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
);

final tNewsModel = NewsModel(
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
);

const tFetchNewsUseCaseParams = FetchNewsUseCaseParams(
  category: 'entertainment',
  search: SearchParams(),
  paginate: PaginateParams(),
);
final tFetchNewsSuccess = [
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
