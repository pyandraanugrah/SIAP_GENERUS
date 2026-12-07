import 'package:firebase_auth/firebase_auth.dart';

class UserRoleService {
  static Future<bool> isAdmin() async {
    try {
      final user = FirebaseAuth.instance.currentUser;

      if (user == null) {
        return false;
      }

      // Memperbarui token agar Custom Claims terbaru terbaca.
      final tokenResult = await user.getIdTokenResult(true);

      return tokenResult.claims?['admin'] == true;
    } catch (e) {
      return false;
    }
  }
}