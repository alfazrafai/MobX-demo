import 'package:api_mobx/core/network/dio_client.dart';
import 'package:api_mobx/features/user/domain/usecase/user_usecase.dart';
import 'package:api_mobx/features/user/presentation/screens/UserHomeScreen.dart';
import 'package:api_mobx/features/user/presentation/store/user_store.dart';
import 'package:flutter/material.dart';

import 'features/user/data/repository/user_repository.dart';

void main() {
  final dioClient = DioClient();
  final userRepository = UserRepository(dioClient);
  final userUseCase = UserUseCase(userRepository);
  final userStore = UserStore(userUseCase);

  runApp(DioApi(userStore: userStore));
}

class DioApi extends StatelessWidget {
  DioApi({super.key, required this.userStore});

  final UserStore userStore;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: UserHomeScreen(userStore: userStore));
  }
}
