import 'package:api_mobx/features/user/presentation/store/user_store.dart';
import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';

class UserHomeScreen extends StatelessWidget {
  const UserHomeScreen({super.key, required this.userStore});

  final UserStore userStore;

  @override
  Widget build(BuildContext context) {
    userStore.loadUsers();
    return Scaffold(
      body: Observer(
        builder: (context) {
          if (userStore.isLoading) {
            return Center(child: CircularProgressIndicator());
          }
          if (userStore.errorMessage != null) {
            return Center(child: Text(userStore.errorMessage.toString()));
          }

          return ListView.builder(
            itemCount: userStore.user.length,
            itemBuilder: (_, index) {
              final user = userStore.user[index];

              return ListTile(
                title: Text(user.name),
                subtitle: Text(user.email),
                leading: CircleAvatar(child: Text(user.name[0].toString())),
              );
            },
          );
        },
      ),
    );
  }
}
