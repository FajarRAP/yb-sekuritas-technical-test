import 'package:equatable/equatable.dart';

class NewsEntity extends Equatable {
  const NewsEntity({
    required this.source,
    required this.author,
    required this.title,
    required this.description,
    required this.content,
    required this.thumbnailUrl,
    required this.url,
    required this.publishedAt,
  });

  final String source;
  final String? author;
  final String title;
  final String? description;
  final String? content;
  final String? thumbnailUrl;
  final String url;
  final DateTime publishedAt;

  String get initials => source.isNotEmpty ? source[0].toUpperCase() : 'N';
  String get contentDisplay => content ?? description ?? '-';
  String get descriptionDisplay => description ?? content ?? '-';

  @override
  List<Object?> get props => [
    source,
    author,
    title,
    description,
    content,
    thumbnailUrl,
    url,
    publishedAt,
  ];
}
