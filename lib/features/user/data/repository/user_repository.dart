import 'package:api_mobx/core/network/dio_client.dart';
import 'package:api_mobx/features/user/data/model/user_model.dart';

class UserRepository {
  final DioClient dioClient;

  UserRepository(this.dioClient);

  Future<List<UserModel>> getALlUSers() async {
    final response = await dioClient.dio.get("users");

    List data = response.data;

    return data.map((e) => UserModel.fromJson(e)).toList();
  }
}
