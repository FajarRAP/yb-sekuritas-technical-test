import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:yb_sekuritas_technical_test/features/auth/data/model/user_model.dart';
import 'package:yb_sekuritas_technical_test/features/auth/domain/entities/user_entity.dart';

import '../../../../core/utils/fixture_reader.dart';
import '../../../../test_data/auth_test_data.dart';

void main() {
  const fixtureReader = FixtureReader(domain: 'auth');
  const model = tUserModel;
  const entity = tUserEntity;

  group('UserModel test', () {
    test('should be a subclass of UserEntity', () {
      // assert
      expect(model, isA<UserEntity>());
    });

    test('should return valid model from json', () {
      // arrange
      final jsonString = fixtureReader.model('user.json');
      final json = jsonDecode(jsonString);

      // act
      final result = UserModel.fromJson(json);

      // assert
      expect(result, model);
    });

    test('should not bring implementation details (toEntity)', () {
      // assert
      final result = model.toEntity();
      expect(result, isNot(isA<UserModel>()));
      expect(result, entity);
    });
  });
}
