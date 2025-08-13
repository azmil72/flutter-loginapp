import 'package:shared_preferences/shared_preferences.dart';

class LocalAuthService {
  static const String _tokenKey = 'auth_token';
  static const String _userKey = 'user_data';
  
  // Hardcoded users untuk demo
  static const List<Map<String, String>> _users = [
    {'email': 'admin@test.com', 'password': '123456', 'name': 'Admin User'},
    {'email': 'user@test.com', 'password': '123456', 'name': 'Regular User'},
    {'email': 'demo@test.com', 'password': '123456', 'name': 'Demo User'},
  ];

  static Future<Map<String, dynamic>> login(String email, String password) async {
    await Future.delayed(const Duration(seconds: 1)); // Simulasi network delay
    
    final user = _users.firstWhere(
      (u) => u['email'] == email && u['password'] == password,
      orElse: () => {},
    );
    
    if (user.isNotEmpty) {
      final prefs = await SharedPreferences.getInstance();
      final token = 'token_${DateTime.now().millisecondsSinceEpoch}';
      
      await prefs.setString(_tokenKey, token);
      await prefs.setString(_userKey, user['name']!);
      
      return {
        'success': true,
        'token': token,
        'user': user,
      };
    }
    
    return {'success': false, 'message': 'Invalid credentials'};
  }

  static Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_tokenKey) != null;
  }

  static Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_tokenKey);
  }

  static Future<String?> getUserName() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_userKey);
  }

  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_tokenKey);
    await prefs.remove(_userKey);
  }
}