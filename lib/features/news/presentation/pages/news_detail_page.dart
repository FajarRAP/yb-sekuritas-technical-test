import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/utils/extensions.dart';
import '../../domain/entities/news_entity.dart';

class NewsDetailPage extends StatelessWidget {
  const NewsDetailPage({super.key, required this.news});

  final NewsEntity news;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.share_outlined)),
          const Gap(8),
        ],
      ),
      body: ListView(
        padding: const .symmetric(horizontal: 24),
        children: [
          // Headline
          Row(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor: context.colorScheme.primary,
                child: Text(
                  news.initials,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: .w700,
                  ),
                ),
              ),
              const Gap(12),
              Column(
                crossAxisAlignment: .start,
                children: [
                  Text(
                    news.source,
                    style: const TextStyle(
                      fontWeight: .w700,
                      fontSize: 14,
                      color: Colors.black87,
                    ),
                  ),
                  const Gap(2),
                  Text(
                    DateFormat('dd MMMM yyyy').format(news.publishedAt),
                    style: TextStyle(color: Colors.grey.shade500, fontSize: 12),
                  ),
                ],
              ),
            ],
          ),
          const Gap(16),
          // Image
          Hero(
            tag: news.url,
            child: ClipRRect(
              borderRadius: .circular(16),
              child: Container(
                width: .infinity,
                height: 250,
                decoration: BoxDecoration(color: Colors.grey.shade200),
                child: Image.network(
                  news.thumbnailUrl ?? '',
                  fit: .cover,
                  errorBuilder: (context, error, stackTrace) =>
                      Container(color: Colors.grey.shade200),
                ),
              ),
            ),
          ),
          const Gap(16),
          // Title
          Text(news.title, style: context.textTheme.headlineSmall),
          const Gap(16),
          // Content
          Text(
            news.contentDisplay,
            style: context.textTheme.bodyLarge?.copyWith(
              color: Colors.grey.shade800,
            ),
          ),
          const Gap(24),
          OutlinedButton.icon(
            onPressed: () async {
              final url = Uri.parse(news.url);
              final result = await launchUrl(url, mode: .externalApplication);

              if (!result && context.mounted) {
                context.showSnackBar(message: 'Could not launch URL');
              }
            },
            icon: const Icon(Icons.open_in_new),
            label: const Text('Read Full Article'),
          ),
          const Gap(8),
          Text(
            'You will be redirected to ${news.source}',
            style: TextStyle(color: Colors.grey.shade400, fontSize: 12),
            textAlign: .center,
          ),
          const Gap(100),
        ],
      ),
      floatingActionButton: const _FAB(),
      floatingActionButtonLocation: .centerDocked,
    );
  }
}

class _FAB extends StatelessWidget {
  const _FAB();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: context.colorScheme.surface,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: .05),
            blurRadius: 4,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      padding: const .symmetric(horizontal: 24, vertical: 4),
      width: .infinity,
      child: Row(
        mainAxisAlignment: .end,
        children: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.bookmark_outline),
          ),
        ],
      ),
    );
  }
}
