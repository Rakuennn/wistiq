import 'package:wistiq_project/src/domain/entities/user_entity.dart';
import 'package:wistiq_project/src/presentation/state_controller/user/model/user_controller_model.dart';

extension UserEntityToControllerModel on UserEntity {
  UserControllerModel toControllerModel() {
    return UserControllerModel(
      id: id,
      name: name,
      lastName: lastName,
      streak: streak,
      enrolledClasses: enrolledClasses,
    );
  }
}
