import '../../../../core/utils/typedefs.dart';
import '../../domain/entities/news_entity.dart';

class NewsModel extends NewsEntity {
  const NewsModel({
    required super.source,
    required super.author,
    required super.title,
    required super.description,
    required super.content,
    required super.thumbnailUrl,
    required super.url,
    required super.publishedAt,
  });

  factory NewsModel.fromJson(JsonMap json) {
    return NewsModel(
      source: json['source']['name'],
      author: json['author'],
      title: json['title'],
      description: json['description'],
      content: json['content'],
      thumbnailUrl: json['urlToImage'],
      url: json['url'],
      publishedAt: DateTime.parse(json['publishedAt']),
    );
  }

  NewsEntity toEntity() {
    return NewsEntity(
      source: source,
      author: author,
      title: title,
      description: description,
      content: content,
      thumbnailUrl: thumbnailUrl,
      url: url,
      publishedAt: publishedAt,
    );
  }
}
