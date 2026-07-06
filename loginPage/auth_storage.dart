import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:home_app/profilePage/profile_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthResult {
  final bool success;
  final String? errorMessage;
  final bool userNotFound;

  AuthResult({required this.success, this.errorMessage, this.userNotFound = false});
}

class AuthStorage {
  static const keyLoggedIn = 'is_logged_in';
  static const keyAuthEmail = 'auth_email';
  static const keyAuthName = 'auth_name';

  static Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return (prefs.getBool(keyLoggedIn) ?? false) && FirebaseAuth.instance.currentUser != null;
  }

  static Future<void> setLoggedIn(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(keyLoggedIn, value);
  }

  static Future<void> logout() async {
    await FirebaseAuth.instance.signOut();
    await setLoggedIn(false);
  }

  static Future<AuthResult> signup({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final credential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      final user = credential.user;
      if (user != null) {
        // Sync to Firestore asynchronously in background (non-blocking)
        FirebaseFirestore.instance.collection('users').doc(user.uid).set({
          'uid': user.uid,
          'name': name,
          'email': email,
        }).catchError((e) {
          // Log error but do not block login/signup
          print("Failed to sync user to Firestore on signup: $e");
        });

        // Store locally
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString(keyAuthName, name);
        await prefs.setString(keyAuthEmail, email);
        await prefs.setString(ProfileStorage.keyName, name);
        await prefs.setString(ProfileStorage.keyEmail, email);
        
        // Reset profile fields for the new user signup
        await prefs.remove(ProfileStorage.keyPhone);
        await prefs.remove(ProfileStorage.keyDob);
        await prefs.remove(ProfileStorage.keyWeight);
        await prefs.remove(ProfileStorage.keyHeight);
        await prefs.remove(ProfileStorage.keyImage);
        
        await setLoggedIn(true);
      }

      return AuthResult(success: true);
    } on FirebaseAuthException catch (e) {
      return AuthResult(success: false, errorMessage: e.message);
    } catch (e) {
      return AuthResult(success: false, errorMessage: e.toString());
    }
  }

  static Future<AuthResult> login(String email, String password) async {
    try {
      final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      final user = credential.user;
      if (user != null) {
        // Fetch user data from Firestore
        final userDoc = await FirebaseFirestore.instance.collection('users').doc(user.uid).get();
        
        String name = email.split('@').first;
        String phone = '';
        String dob = '';
        String weight = '';
        String height = '';

        if (userDoc.exists) {
          final data = userDoc.data();
          if (data != null) {
            name = data['name'] as String? ?? name;
            phone = data['phone'] as String? ?? '';
            dob = data['dob'] as String? ?? '';
            weight = data['weight'] as String? ?? '';
            height = data['height'] as String? ?? '';
          }
        }

        // Sync to Firestore to ensure existence/merge
        FirebaseFirestore.instance.collection('users').doc(user.uid).set({
          'uid': user.uid,
          'name': name,
          'email': email,
        }, SetOptions(merge: true)).catchError((e) {
          print("Failed to sync user to Firestore on login: $e");
        });

        // Store locally
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString(keyAuthName, name);
        await prefs.setString(keyAuthEmail, email);
        await prefs.setString(ProfileStorage.keyName, name);
        await prefs.setString(ProfileStorage.keyEmail, email);
        await prefs.setString(ProfileStorage.keyPhone, phone);
        await prefs.setString(ProfileStorage.keyDob, dob);
        await prefs.setString(ProfileStorage.keyWeight, weight);
        await prefs.setString(ProfileStorage.keyHeight, height);
        await prefs.remove(ProfileStorage.keyImage); // Clear old user's local image reference
        
        await setLoggedIn(true);
      }

      return AuthResult(success: true);
    } on FirebaseAuthException catch (e) {
      final isUserNotFound = e.code == 'user-not-found';
      return AuthResult(
        success: false,
        errorMessage: e.message,
        userNotFound: isUserNotFound,
      );
    } catch (e) {
      return AuthResult(success: false, errorMessage: e.toString());
    }
  }
}
