import 'dart:convert';

import 'package:flutter/services.dart';

import '../models/user.model.dart';

class UserService {
  //mock method to get user list
  Future<List<User>> getUserList() async {
    await Future.delayed(const Duration(seconds: 1));
    final users = await rootBundle.loadString('assets/mock_jsons.json');
    print(users);
    final list = jsonDecode(users) as List<dynamic>;
    return list.map((e) => User.fromJson(e as Map<String, dynamic>)).toList();
    /*final list = jsonDecode(users);
    return list.map((e) => User.fromJson(e as Map<String, dynamic>)).toList();
    final list = jsonDecode(users);
    return list.map((user) => User.fromJson(user as Map<String,dynamic>)).toList();*/
  }
}