import 'models.dart';
import 'dummy_data.dart';

class UserService {
  // Check if an email exists in the user database
  Future<bool> checkEmailExists(String email) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return _users.any((entry) => entry['user'].email == email);
  }

  // Change the password for a user with the given email
  Future<bool> changePassword({
    required String email,
    required String oldPassword,
    required String newPassword,
  }) async {
    await Future.delayed(const Duration(milliseconds: 500));
    final userIndex = _users.indexWhere((entry) => entry['user'].email == email && entry['password'] == oldPassword);
    if (userIndex != -1) {
      _users[userIndex]['password'] = newPassword;
      return true;
    }
    return false;
  }
  // Simulate a database of users. In a real app, this would be a database call.
  // We start with the default user from DummyData.
  static final List<Map<String, dynamic>> _users = [
    {
      'user': DummyData.user,
      'password': 'password123',
    }
  ];

  Future<User?> login(String email, String password) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));

    try {
      final userEntry = _users.firstWhere(
        (entry) =>
            entry['user'].email == email && entry['password'] == password,
      );
      return userEntry['user'];
    } catch (e) {
      // User not found
      return null;
    }
  }

  Future<Map<String, dynamic>> signUp({
    required String fullName,
    required String email,
    required String password,
  }) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));

    // Check if user with the same name or email already exists
    if (_users.any((entry) => entry['user'].email == email)) {
      return {'user': null, 'error': 'An account with this email already exists.'};
    }
    if (_users.any((entry) => entry['user'].name == fullName)) {
      return {'user': null, 'error': 'An account with this name already exists.'};
    }

    // Create and "store" the new user
    final newUser = User(
      id: 'u${_users.length + 1}',
      name: fullName,
      email: email,
      avatarUrl: 'https://ui-avatars.com/api/?name=${fullName.replaceAll(' ', '+')}&background=673AB7&color=fff&size=128',
    );

    _users.add({
      'user': newUser,
      'password': password,
    });

    return {'user': newUser, 'error': null};
  }
}