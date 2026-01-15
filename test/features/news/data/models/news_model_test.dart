import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:yb_sekuritas_technical_test/features/news/data/models/news_model.dart';
import 'package:yb_sekuritas_technical_test/features/news/domain/entities/news_entity.dart';

import '../../../../core/utils/fixture_reader.dart';
import '../../../../test_data/news_test_data.dart';

void main() {
  const fixtureReader = FixtureReader(domain: 'news');
  final model = tNewsModel;
  final entity = tNewsEntity;

  group('NewsModel test', () {
    test('should be a subclass of NewsEntity', () {
      // assert
      expect(model, isA<NewsEntity>());
    });

    test('should return valid model from json', () {
      // arrange
      final jsonString = fixtureReader.model('news.json');
      final json = jsonDecode(jsonString);

      // act
      final result = NewsModel.fromJson(json);

      // assert
      expect(result, model);
    });

    test('should not bring implementation details (toEntity)', () {
      // assert
      final result = model.toEntity();
      expect(result, isNot(isA<NewsModel>()));
      expect(result, entity);
    });
  });
}
