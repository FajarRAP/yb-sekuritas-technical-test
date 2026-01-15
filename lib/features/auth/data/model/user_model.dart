import '../../../../core/utils/typedefs.dart';
import '../../domain/entities/user_entity.dart';

class UserModel extends UserEntity {
  const UserModel({
    required super.id,
    required super.name,
    required super.email,
  });

  factory UserModel.fromJson(JsonMap json) {
    return UserModel(id: json['id'], name: json['name'], email: json['email']);
  }

  UserEntity toEntity() {
    return UserEntity(id: id, name: name, email: email);
  }
}
