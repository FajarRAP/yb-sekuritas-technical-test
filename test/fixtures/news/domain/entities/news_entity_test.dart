import 'package:flutter_test/flutter_test.dart';

import '../../../../test_data/news_test_data.dart';

void main() {
  group('NewsEntity test', () {
    test('should support value equality', () {
      // arrange
      final news1 = tNewsEntity;
      final news2 = tNewsEntity;

      // assert
      expect(news1, news2);
    });
  });
}
