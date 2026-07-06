
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:home_app/language_provider.dart';
import 'package:home_app/homePage/quickAction/health_page.dart';
import 'package:home_app/homePage/quickAction/report_page.dart';
import 'package:home_app/homePage/quickAction/water_page.dart';
import 'package:home_app/profilePage/profile_storage.dart';
import 'package:home_app/workoutScreen/workout_start_page.dart';
import 'package:home_app/homePage/streak_page.dart';
import 'package:home_app/homePage/pro_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String _userName = '';

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    final profile = await ProfileStorage.load();
    if (mounted) {
      setState(() => _userName = profile.name);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? Colors.white : Colors.black87;
    final languageProvider = Provider.of<LanguageProvider>(context);

    final List<Map<String, String>> defaultExercises = [
      {
        "key": "punches",
        "name": "Punches",
        "duration": "00:30",
        "image": "assets/images/punches.png",
      },
      {
        "key": "chest_press_pulse",
        "name": "Chest Press Pulse",
        "duration": "00:30",
        "image": "assets/images/chest_press_pulse.png",
      },
      {
        "key": "knee_push_ups",
        "name": "Knee Push Ups",
        "duration": "00:30",
        "image": "assets/images/knee_pushups.png",
      },
      {
        "key": "plank",
        "name": "Plank Hold",
        "duration": "00:30",
        "image": "assets/images/plank.png",
      }
    ];

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // HEADER
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "HOME WORKOUT",
                    style: TextStyle(
                      color: textColor,
                      fontSize: 26,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 0.5,
                    ),
                  ),
                  Row(
                    children: [
                      // Streak Flame navigation
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => const StreakPage()),
                          );
                        },
                        child: const Icon(
                          Icons.local_fire_department,
                          color: Color(0xFFFF5252),
                          size: 32,
                        ),
                      ),
                      const SizedBox(width: 12),
                      // PRO Badge navigation
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => const ProPage()),
                          );
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFEE1C7),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: const [
                              Icon(
                                Icons.workspace_premium,
                                color: Color(0xFF8A5A36),
                                size: 16,
                              ),
                              SizedBox(width: 4),
                              Text(
                                "PRO",
                                style: TextStyle(
                                  color: Color(0xFF8A5A36),
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13,
                                ),
                              ),
                              SizedBox(width: 2),
                              Icon(
                                Icons.north_east,
                                color: Color(0xFF8A5A36),
                                size: 13,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 20),
              // Welcome Card
              Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: const LinearGradient(
                  colors: [Colors.cyan, Colors.blue],
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _userName.isNotEmpty
                        ? '${languageProvider.translate('welcome_back')}, $_userName 👋'
                        : '${languageProvider.translate('welcome_back')} 👋',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    languageProvider.translate('stay_strong_today'),
                    style: const TextStyle(color: Colors.white70, fontSize: 16),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            Text(
              languageProvider.translate('today_stats'),
              style: TextStyle(
                color: textColor,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            Row(
              children: [
                Expanded(
                  child: _buildStatCard(
                    Icons.local_fire_department,
                    "450",
                    languageProvider.translate('calories'),
                    Colors.orange,
                  ),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: _buildStatCard(
                    Icons.timer,
                    "45",
                    languageProvider.translate('minutes'),
                    Colors.green,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 15),

            Row(
              children: [
                Expanded(
                  child: _buildStatCard(
                    Icons.directions_walk,
                    "7500",
                    languageProvider.translate('steps'),
                    Colors.purple,
                  ),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: _buildStatCard(
                    Icons.fitness_center,
                    "85%",
                    languageProvider.translate('progress'),
                    Colors.red,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 30),

            Text(
              languageProvider.translate('quick_actions'),
              style: TextStyle(
                color: textColor,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

          Row(
  mainAxisAlignment: MainAxisAlignment.spaceAround,
  children: [
    _quickButton(
      context,
      Icons.play_arrow,
      languageProvider.translate('start'),
      WorkoutStartPage(customExercises: defaultExercises),
    ),

    _quickButton(
      context,
      Icons.bar_chart,
      languageProvider.translate('report'),
      const ReportPage(),
    ),

    _quickButton(
      context,
      Icons.favorite,
      languageProvider.translate('health'),
      const HealthPage(),
    ),

    _quickButton(
      context,
      Icons.water_drop,
      languageProvider.translate('water'),
      const WaterTrackerApp(),
    ),
  ],
),

            const SizedBox(height: 30),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  const Icon(Icons.emoji_events, color: Colors.amber, size: 50),
                  const SizedBox(height: 10),
                  Text(
                    languageProvider.translate('workout_streak'),
                    style: TextStyle(color: textColor, fontSize: 20),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    languageProvider.translate('days_streak'),
                    style: TextStyle(
                      color: isDark ? Colors.cyanAccent : Colors.cyan,
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              height: 60,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: isDark ? Colors.cyanAccent : Colors.cyan,
                  foregroundColor: isDark ? Colors.black : Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => WorkoutStartPage(customExercises: defaultExercises),
                    ),
                  );
                },
                icon: Icon(Icons.play_arrow, color: isDark ? Colors.black : Colors.white),
                label: Text(
                  languageProvider.translate('start_workout_btn'),
                  style: TextStyle(
                    color: isDark ? Colors.black : Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

  Widget _buildStatCard(
    IconData icon,
    String value,
    String title,
    Color color,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 35),
          const SizedBox(height: 10),
          Text(
            value,
            style: TextStyle(
              color: isDark ? Colors.white : Colors.black87,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(title, style: const TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }

  Widget _quickButton(
    BuildContext context,
    IconData icon,
    String title,
    Widget page,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => page));
      },
      child: Column(
        children: [
          CircleAvatar(
            radius: 28,
            backgroundColor: isDark ? Colors.cyanAccent : Colors.cyan,
            child: Icon(icon, color: isDark ? Colors.black : Colors.white),
          ),
          const SizedBox(height: 8),
          Text(title, style: TextStyle(color: isDark ? Colors.white : Colors.black87)),
        ],
      ),
    );
  }
}
