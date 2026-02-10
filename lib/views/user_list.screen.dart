import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:userlist/controllers/user.controller.dart';

class UserList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('User List'),
      ),
      body: Consumer<UserController>(
        builder: (context, controller, _) {
          if(controller.isLoading) {
            return Center(
              child: CircularProgressIndicator(),
            );
          }
          if(controller.error.isNotEmpty) {
            return Center(
              child: Text('Error: ${controller.error}'),
            );
          }
          if(controller.userList.isEmpty) {
            return Center(
              child: Text('No users found.'),
            );
          } else {
            return ListView.builder(
              itemCount: controller.userList.length,
              itemBuilder: (context, index) {
                return Card(
                  child: ListTile(
                    title: Text(controller.userList[index].name),
                    subtitle: Text(controller.userList[index].email),
                  ),
                );
              },
            );
          }
        }
      ),
    );
  }
}