import 'package:hive/hive.dart';

class AuthService {
  final usersBox = Hive.box('users');
  final authBox = Hive.box('auth');

  Future<void> register(String email, String password) async {
    await usersBox.put(email, {
      'email': email,
      'password': password,
    });
  }

  Future<bool> login(String email, String password) async {
    final user = usersBox.get(email);

    if (user != null && user['password'] == password) {
      await authBox.put('currentUser', email);
      return true;                                                                                                                      
    }
    return false;
  }

  String? getCurrentUser() {
    return authBox.get('currentUser');
  }

  Future<void> logout() async {
    await authBox.delete('currentUser');
  }
}