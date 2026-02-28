import 'package:hive/hive.dart';
import '../models/user.dart';

class LoginRepository {
  Future<bool> login(String username, String password) async {
    var userBox = Hive.box<User>('users');
    for (var user in userBox.values) {
      if (user.username == username && user.password == password) {
        return true;
      }
    }
    return false;
  }
}

