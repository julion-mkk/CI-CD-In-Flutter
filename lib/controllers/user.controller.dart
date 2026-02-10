import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:userlist/models/user.model.dart';
import 'package:userlist/services/user.service.dart';

class UserController with ChangeNotifier {
  List<User> userList = [];
  bool isLoading = false;
  String error = '';

  void addUser(User user) {
    userList.add(user);
    notifyListeners();
  }

  Future<void> getUsers() async {
    try {
      isLoading = true;
      notifyListeners();
      final userService = UserService();
      userList = await userService.getUserList();
      isLoading = false;
      notifyListeners();
    } catch (error) {
      isLoading = false;
      this.error = error.toString();
      notifyListeners();
    }
  }
}