import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:home_app/theme_provider.dart';
import 'package:home_app/language_provider.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool notificationsEnabled = true;
  bool workoutReminders = true;

  void _showLanguageDialog(BuildContext context, LanguageProvider languageProvider) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Theme.of(context).cardColor,
        title: Text(
          languageProvider.translate('select_language'),
          style: TextStyle(color: isDark ? Colors.white : Colors.black87),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: AppLanguage.values.map((lang) {
            String name;
            switch (lang) {
              case AppLanguage.english: name = 'English'; break;
              case AppLanguage.tamil: name = 'Tamil (தமிழ்)'; break;
              case AppLanguage.hindi: name = 'Hindi (हिन्दी)'; break;
              case AppLanguage.malayalam: name = 'Malayalam (മലയാളം)'; break;
              case AppLanguage.kannada: name = 'Kannada (ಕನ್ನಡ)'; break;
              case AppLanguage.telugu: name = 'Telugu (తెలుగు)'; break;
            }
            return ListTile(
              title: Text(name, style: TextStyle(color: isDark ? Colors.white70 : Colors.black87)),
              trailing: languageProvider.currentLanguage == lang
                  ? Icon(Icons.check, color: isDark ? Colors.cyanAccent : Colors.cyan)
                  : null,
              onTap: () {
                languageProvider.changeLanguage(lang);
                Navigator.pop(context);
              },
            );
          }).toList(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final languageProvider = Provider.of<LanguageProvider>(context);
    final isDark = themeProvider.isDarkMode;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        elevation: 0,
        iconTheme: IconThemeData(color: isDark ? Colors.white : Colors.black87),
        title: Text(
          languageProvider.translate('settings'),
          style: TextStyle(color: isDark ? Colors.white : Colors.black87),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _sectionTitle(languageProvider.translate('general')),
          _settingsCard([
            _switchTile(
              icon: Icons.notifications_outlined,
              iconColor: Colors.cyanAccent,
              title: languageProvider.translate('notifications'),
              subtitle: languageProvider.translate('receive_notifications'),
              value: notificationsEnabled,
              onChanged: (value) {
                setState(() => notificationsEnabled = value);
              },
            ),
            _divider(),
            _switchTile(
              icon: Icons.dark_mode_outlined,
              iconColor: Colors.purpleAccent,
              title: languageProvider.translate('dark_mode'),
              subtitle: languageProvider.translate('use_dark_theme'),
              value: isDark,
              onChanged: (value) {
                themeProvider.toggleTheme();
              },
            ),
            _divider(),
            _switchTile(
              icon: Icons.alarm,
              iconColor: Colors.orange,
              title: languageProvider.translate('workout_reminders'),
              subtitle: languageProvider.translate('daily_workout_alerts'),
              value: workoutReminders,
              onChanged: (value) {
                setState(() => workoutReminders = value);
              },
            ),
          ]),
          const SizedBox(height: 20),
          _sectionTitle(languageProvider.translate('account')),
          _settingsCard([
            _navTile(
              icon: Icons.lock_outline,
              iconColor: Colors.amber,
              title: languageProvider.translate('privacy_security'),
              onTap: () {},
            ),
            _divider(),
            _navTile(
              icon: Icons.language,
              iconColor: Colors.blueAccent,
              title: languageProvider.translate('language'),
              subtitle: languageProvider.languageName,
              onTap: () => _showLanguageDialog(context, languageProvider),
            ),
          ]),
          const SizedBox(height: 20),
          _sectionTitle(languageProvider.translate('support')),
          _settingsCard([
            _navTile(
              icon: Icons.help_outline,
              iconColor: Colors.greenAccent,
              title: languageProvider.translate('help_support'),
              onTap: () {},
            ),
            _divider(),
            _navTile(
              icon: Icons.info_outline,
              iconColor: Colors.white54,
              title: languageProvider.translate('about_app'),
              subtitle: languageProvider.translate('version'),
              onTap: () {},
            ),
          ]),
        ],
      ),
    );
  }

  Widget _sectionTitle(String title) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 10),
      child: Text(
        title,
        style: TextStyle(
          color: isDark ? Colors.white54 : Colors.black54,
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _settingsCard(List<Widget> children) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(children: children),
    );
  }

  Widget _divider() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Divider(
      height: 1,
      indent: 56,
      color: isDark ? Colors.white12 : Colors.black12,
    );
  }

  Widget _switchTile({
    required IconData icon,
    required Color iconColor,
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return SwitchListTile(
      secondary: Icon(icon, color: iconColor),
      title: Text(title, style: TextStyle(color: isDark ? Colors.white : Colors.black87)),
      subtitle: Text(subtitle, style: TextStyle(color: isDark ? Colors.white54 : Colors.black54)),
      value: value,
      activeThumbColor: isDark ? Colors.cyanAccent : Colors.cyan,
      activeTrackColor: isDark ? Colors.cyanAccent.withOpacity(0.5) : Colors.cyan.withOpacity(0.4),
      onChanged: onChanged,
    );
  }

  Widget _navTile({
    required IconData icon,
    required Color iconColor,
    required String title,
    String? subtitle,
    required VoidCallback onTap,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return ListTile(
      leading: Icon(icon, color: iconColor),
      title: Text(title, style: TextStyle(color: isDark ? Colors.white : Colors.black87)),
      subtitle: subtitle != null
          ? Text(subtitle, style: TextStyle(color: isDark ? Colors.white54 : Colors.black54))
          : null,
      trailing: Icon(Icons.arrow_forward_ios, color: isDark ? Colors.white38 : Colors.black38, size: 16),
      onTap: onTap,
    );
  }
}
