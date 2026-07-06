import 'dart:io';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:home_app/language_provider.dart';
import 'package:home_app/loginPage/auth_storage.dart';
import 'package:home_app/loginPage/login_page.dart';
import 'package:home_app/profilePage/MyprofilePage.dart';
import 'package:home_app/profilePage/profile_storage.dart';
import 'package:home_app/profilePage/settings_page.dart';

class ProfilePage extends StatefulWidget {
  final VoidCallback? onProfileUpdated;

  const ProfilePage({super.key, this.onProfileUpdated});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  File? _profileImage;
  String _userName = 'Hari';
  String _dob = '';
  String _weight = '';
  String _height = '';

  @override
  void initState() {
    super.initState();
    _loadProfileData();
  }

  Future<void> _loadProfileData() async {
    final profile = await ProfileStorage.load();
    if (mounted) {
      setState(() {
        _profileImage = profile.image;
        _userName = profile.name.isNotEmpty ? profile.name : 'Hari';
        _dob = profile.dob;
        _weight = profile.weight;
        _height = profile.height;
      });
    }
  }

  Future<void> _openMyProfile() async {
    final saved = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (context) => const MyProfilePage()),
    );

    if (saved == true) {
      await _loadProfileData();
      widget.onProfileUpdated?.call();
    }
  }

  void _openSettings() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const SettingsPage()),
    );
  }

  Future<void> _logout() async {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final languageProvider = Provider.of<LanguageProvider>(context, listen: false);
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Theme.of(context).cardColor,
        title: Text(languageProvider.translate('logout'), style: TextStyle(color: isDark ? Colors.white : Colors.black87)),
        content: Text(
          languageProvider.translate('logout_confirm'),
          style: TextStyle(color: isDark ? Colors.white70 : Colors.black54),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(languageProvider.translate('cancel')),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(languageProvider.translate('logout'), style: const TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );

    if (confirm != true || !mounted) return;

    await AuthStorage.logout();

    if (mounted) {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => const LoginPage()),
        (route) => false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final languageProvider = Provider.of<LanguageProvider>(context);
    final currentUserId = FirebaseAuth.instance.currentUser?.uid ?? '';

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        elevation: 0,
        title: Text(
          languageProvider.translate('profile'),
          style: TextStyle(color: isDark ? Colors.white : Colors.black87),
        ),
      ),
      body: StreamBuilder<DocumentSnapshot>(
        stream: FirebaseFirestore.instance.collection('users').doc(currentUserId).snapshots(),
        builder: (context, snapshot) {
          final data = snapshot.data?.data() as Map<String, dynamic>?;
          
          final String name = data != null ? data['name'] as String? ?? _userName : _userName;
          final String dob = data != null ? data['dob'] as String? ?? _dob : _dob;
          final String weight = data != null ? data['weight'] as String? ?? _weight : _weight;
          final String height = data != null ? data['height'] as String? ?? _height : _height;
          final String? imageUrl = data != null ? data['imageUrl'] as String? : null;
          final String email = data != null ? data['email'] as String? ?? (FirebaseAuth.instance.currentUser?.email ?? '') : (FirebaseAuth.instance.currentUser?.email ?? '');

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                CircleAvatar(
                  radius: 50,
                  backgroundColor: Theme.of(context).cardColor,
                  backgroundImage: imageUrl != null && imageUrl.isNotEmpty
                      ? MemoryImage(base64Decode(imageUrl))
                      : (_profileImage != null ? FileImage(_profileImage!) : null),
                  child: (imageUrl == null || imageUrl.isEmpty) && _profileImage == null
                      ? Icon(Icons.person, size: 60, color: isDark ? Colors.white54 : Colors.black54)
                      : null,
                ),
                const SizedBox(height: 12),
                Text(
                  name,
                  style: TextStyle(
                    color: isDark ? Colors.white : Colors.black87,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                if (email.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(
                    email,
                    style: TextStyle(
                      color: isDark ? Colors.white70 : Colors.black54,
                      fontSize: 14,
                    ),
                  ),
                ],
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildInfoChip(context, Icons.monitor_weight_outlined, weight.isNotEmpty ? "$weight kg" : "--", languageProvider.translate('weight')),
                    _buildInfoChip(context, Icons.height_outlined, height.isNotEmpty ? "$height cm" : "--", languageProvider.translate('height')),
                    _buildInfoChip(context, Icons.calendar_today_outlined, dob.isNotEmpty ? dob : "--", languageProvider.translate('dob')),
                  ],
                ),
                const SizedBox(height: 25),
                Card(
                  color: Theme.of(context).cardColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: ListTile(
                    leading: CircleAvatar(
                      radius: 20,
                      backgroundColor: Theme.of(context).cardColor,
                      backgroundImage: imageUrl != null && imageUrl.isNotEmpty
                          ? MemoryImage(base64Decode(imageUrl))
                          : (_profileImage != null ? FileImage(_profileImage!) : null),
                      child: (imageUrl == null || imageUrl.isEmpty) && _profileImage == null
                          ? Icon(Icons.person, color: isDark ? Colors.white54 : Colors.black54, size: 20)
                          : null,
                    ),
                    title: Text(
                      languageProvider.translate('my_profile'),
                      style: TextStyle(color: isDark ? Colors.white : Colors.black87),
                    ),
                    trailing: Icon(
                      Icons.arrow_forward_ios,
                      color: isDark ? Colors.white54 : Colors.black54,
                      size: 18,
                    ),
                    onTap: _openMyProfile,
                  ),
                ),
                const SizedBox(height: 15),
                Card(
                  color: Theme.of(context).cardColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: ListTile(
                    leading: const Icon(
                      Icons.settings,
                      color: Colors.orange,
                    ),
                    title: Text(
                      languageProvider.translate('settings'),
                      style: TextStyle(color: isDark ? Colors.white : Colors.black87),
                    ),
                    trailing: Icon(
                      Icons.arrow_forward_ios,
                      color: isDark ? Colors.white54 : Colors.black54,
                      size: 18,
                    ),
                    onTap: _openSettings,
                  ),
                ),
                const SizedBox(height: 15),
                Card(
                  color: Theme.of(context).cardColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: ListTile(
                    leading: const Icon(
                      Icons.logout,
                      color: Colors.red,
                    ),
                    title: Text(
                      languageProvider.translate('logout'),
                      style: TextStyle(color: isDark ? Colors.white : Colors.black87),
                    ),
                    onTap: _logout,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildInfoChip(BuildContext context, IconData icon, String value, String label) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? Colors.white : Colors.black87;
    return Container(
      width: 100,
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: isDark ? Colors.white12 : Colors.black12),
      ),
      child: Column(
        children: [
          Icon(icon, color: isDark ? Colors.cyanAccent : Colors.cyan, size: 24),
          const SizedBox(height: 6),
          Text(
            value,
            style: TextStyle(
              color: textColor,
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: const TextStyle(
              color: Colors.grey,
              fontSize: 11,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
