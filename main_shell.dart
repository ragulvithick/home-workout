import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:home_app/homePage/mainHome.dart';
import 'package:home_app/profilePage/profilePage.dart';
import 'package:home_app/workoutScreen/workout_page.dart';
import 'package:home_app/chat/chat_list_screen.dart';
import 'package:home_app/calling/incoming_call_listener.dart';

class MainShellPage extends StatefulWidget {
  final int initialIndex;

  const MainShellPage({super.key, this.initialIndex = 0});

  @override
  State<MainShellPage> createState() => _MainShellPageState();
}

class _MainShellPageState extends State<MainShellPage> {
  late int _currentIndex;
  int _profileVersion = 0;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
  }

  void _refreshProfile() {
    setState(() => _profileVersion++);
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final currentUserId = FirebaseAuth.instance.currentUser?.uid ?? '';

    return IncomingCallListener(
      currentUserId: currentUserId,
      child: Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        body: IndexedStack(
          index: _currentIndex,
          children: [
            HomePage(key: ValueKey('home_$_profileVersion')),
            WorkoutPage(key: ValueKey('workout_$_profileVersion')),
            const ChatListScreen(key: ValueKey('chat')),
            ProfilePage(onProfileUpdated: _refreshProfile),
          ],
        ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        type: BottomNavigationBarType.fixed, // Set type to fixed to display all 4 items cleanly
        backgroundColor: Theme.of(context).cardColor,
        selectedItemColor: isDark ? Colors.cyanAccent : Colors.cyan,
        unselectedItemColor: Colors.grey,
        onTap: (index) => setState(() => _currentIndex = index),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.fitness_center),
            label: 'Workout',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.chat),
            label: 'Chat',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    ),
  );
}
}
