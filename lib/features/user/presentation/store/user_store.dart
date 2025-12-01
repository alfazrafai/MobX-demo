import 'package:api_mobx/features/user/data/model/user_model.dart';
import 'package:mobx/mobx.dart';

import '../../domain/usecase/user_usecase.dart';

part 'user_store.g.dart';

class UserStore = _UserStore with _$UserStore;

abstract class _UserStore with Store {
  final UserUseCase userUseCase;

  _UserStore(this.userUseCase);

  @observable
  ObservableList<UserModel> user = ObservableList<UserModel>();

  @observable
  bool isLoading = false;

  @observable
  String? errorMessage;

  @action
  Future<void> loadUsers() async {
    try {
      isLoading = true;
      errorMessage = null;

      final data = await userUseCase();
      user.clear();
      user.addAll(data);
    } catch (e) {
      errorMessage = e.toString();
    } finally {
      isLoading = false;
    }
  }
}
