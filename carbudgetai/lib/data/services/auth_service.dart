import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/auth_user_model.dart';

class AuthService {
  // Using 10.0.2.2 for Android emulator to access the host's localhost (5000)
  // Use localhost for Desktop/Web
  final String _baseUrl = 'http://72.61.176.130:5000';

  Future<AuthUserModel?> login(String email, String password) async {
    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/login'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'email': email, 'password': password}),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final userData = data['user'];
        return AuthUserModel(
          id: userData['id'],
          displayName: userData['display_name'],
          email: userData['email'],
          photoUrl: userData['photo_url'],
        );
      } else {
        final error = jsonDecode(response.body)['error'];
        throw Exception(error ?? "Giriş başarısız.");
      }
    } catch (e) {
      throw Exception("Hata: ${e.toString()}");
    }
  }

  Future<AuthUserModel?> register(String email, String password, {String? displayName}) async {
    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/register'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'email': email, 
          'password': password,
          'display_name': displayName,
        }),
      );

      if (response.statusCode == 201) {
        final data = jsonDecode(response.body);
        final userData = data['user'];
        return AuthUserModel(
          id: userData['id'],
          displayName: userData['display_name'],
          email: userData['email'],
          photoUrl: userData['photo_url'],
        );
      } else {
        final error = jsonDecode(response.body)['error'];
        throw Exception(error ?? "Kayıt başarısız.");
      }
    } catch (e) {
      throw Exception("Hata: ${e.toString()}");
    }
  }

  // Maintaining signature for UI compatibility
  Future<AuthUserModel?> signInWithGoogle() async {
    // For now, redirect to a simple login or return mock
    return login("test@example.com", "password123");
  }

  Future<void> signOut() async {
    // No-op for mock auth
  }
}
