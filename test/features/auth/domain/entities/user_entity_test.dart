import 'package:flutter_test/flutter_test.dart';

import '../../../../test_data/auth_test_data.dart';

void main() {
  group('UserEntity test', () {
    test('should support value equality', () {
      // arrange
      const user1 = tUserEntity;
      const user2 = tUserEntity;

      // assert
      expect(user1, user2);
    });
  });
}
