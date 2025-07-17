import 'package:encrypted_shared_preferences/encrypted_shared_preferences.dart';

class UserRepository {
  final EncryptedSharedPreferences _prefs = EncryptedSharedPreferences();

  Future<void> saveData({
    required String firstName,
    required String lastName,
    required String phone,
    required String email,
  }) async {
    await _prefs.setString('firstName', firstName);
    await _prefs.setString('lastName', lastName);
    await _prefs.setString('phone', phone);
    await _prefs.setString('email', email);
  }

  Future<Map<String, String>> loadData() async {
    final firstName = await _prefs.getString('firstName') ?? '';
    final lastName = await _prefs.getString('lastName') ?? '';
    final phone = await _prefs.getString('phone') ?? '';
    final email = await _prefs.getString('email') ?? '';
    return {
      'firstName': firstName,
      'lastName': lastName,
      'phone': phone,
      'email': email,
    };
  }
}
