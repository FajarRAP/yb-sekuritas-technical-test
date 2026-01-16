import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:intl/intl.dart';

import '../../../../core/utils/extensions.dart';
import '../../domain/entities/news_entity.dart';

class NewsListItem extends StatelessWidget {
  const NewsListItem({super.key, this.onTap, required this.news});

  final VoidCallback? onTap;
  final NewsEntity news;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const .symmetric(horizontal: 24),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: .circular(12)),
      clipBehavior: .antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const .all(12),
          child: Row(
            crossAxisAlignment: .start,
            children: [
              Container(
                clipBehavior: .antiAlias,
                decoration: BoxDecoration(borderRadius: .circular(8)),
                width: 100,
                height: 100,
                child: Image.network(news.thumbnailUrl, fit: .cover),
              ),
              const Gap(12),
              Expanded(
                child: Column(
                  crossAxisAlignment: .start,
                  children: [
                    _SourceChip(text: news.source),
                    const Gap(6),
                    Text(
                      news.title,
                      style: context.textTheme.titleSmall?.copyWith(
                        fontWeight: .w700,
                      ),
                      maxLines: 2,
                      overflow: .ellipsis,
                    ),
                    const Gap(4),
                    Text(
                      news.description,
                      style: context.textTheme.bodySmall?.copyWith(
                        color: Colors.grey.shade600,
                      ),
                      maxLines: 2,
                      overflow: .ellipsis,
                    ),
                    const Gap(8),
                    Row(
                      children: [
                        const Icon(
                          Icons.calendar_today_rounded,
                          size: 14,
                          color: Colors.grey,
                        ),
                        const Gap(4),
                        Text(
                          DateFormat('dd MMM yyyy').format(news.publishedAt),
                          style: context.textTheme.bodySmall?.copyWith(
                            color: Colors.grey,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SourceChip extends StatelessWidget {
  const _SourceChip({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const .symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: context.colorScheme.primaryContainer,
        borderRadius: .circular(4),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: context.colorScheme.primary,
          fontSize: 10,
          fontWeight: .w700,
        ),
      ),
    );
  }
}
