import 'dart:io';

import 'package:shared_preferences/shared_preferences.dart';

class UserProfile {
  final String name;
  final String email;
  final String phone;
  final String dob;
  final String weight;
  final String height;
  final File? image;

  const UserProfile({
    this.name = '',
    this.email = '',
    this.phone = '',
    this.dob = '',
    this.weight = '',
    this.height = '',
    this.image,
  });
}

class ProfileStorage {
  static const keyName = 'user_name';
  static const keyEmail = 'user_email';
  static const keyPhone = 'user_phone';
  static const keyDob = 'user_dob';
  static const keyWeight = 'user_weight';
  static const keyHeight = 'user_height';
  static const keyImage = 'profile_image';

  static Future<UserProfile> load() async {
    final prefs = await SharedPreferences.getInstance();

    final imagePath = prefs.getString(keyImage);
    File? image;
    if (imagePath != null && File(imagePath).existsSync()) {
      image = File(imagePath);
    }

    return UserProfile(
      name: prefs.getString(keyName) ?? '',
      email: prefs.getString(keyEmail) ?? '',
      phone: prefs.getString(keyPhone) ?? '',
      dob: prefs.getString(keyDob) ?? '',
      weight: prefs.getString(keyWeight) ?? '',
      height: prefs.getString(keyHeight) ?? '',
      image: image,
    );
  }

  static Future<void> save({
    required String name,
    required String email,
    required String phone,
    required String dob,
    required String weight,
    required String height,
    File? image,
  }) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString(keyName, name);
    await prefs.setString(keyEmail, email);
    await prefs.setString(keyPhone, phone);
    await prefs.setString(keyDob, dob);
    await prefs.setString(keyWeight, weight);
    await prefs.setString(keyHeight, height);

    if (image != null) {
      await prefs.setString(keyImage, image.path);
    }
  }
}
