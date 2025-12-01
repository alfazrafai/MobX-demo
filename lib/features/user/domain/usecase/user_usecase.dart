import 'package:api_mobx/features/user/data/model/user_model.dart';
import 'package:api_mobx/features/user/data/repository/user_repository.dart';

class UserUseCase {
  final UserRepository userRepository;

  UserUseCase(this.userRepository);

  Future<List<UserModel>> call() async {
    return await userRepository.getALlUSers();
  }
}
