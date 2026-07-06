import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:home_app/language_provider.dart';
import 'package:home_app/workoutScreen/workout_start_page.dart';
import 'package:home_app/workoutScreen/workout_details_page.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:home_app/homePage/streak_page.dart';
import 'package:home_app/homePage/pro_page.dart';
import 'package:home_app/workoutScreen/body_focus_workout_page.dart';


class WorkoutPage extends StatefulWidget {
  const WorkoutPage({super.key});

  @override
  State<WorkoutPage> createState() => _WorkoutPageState();
}

class _WorkoutPageState extends State<WorkoutPage> {
  bool _showAll = false;

  @override
  void initState() {
    super.initState();
  }

  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;
  CalendarFormat _calendarFormat = CalendarFormat.week;

  // All 8 workout items
  final List<Map<String, dynamic>> _allWorkouts = [
    {
      'title': 'Push Up',
      'key': 'push_up',
      'image': "assets/images/pushup.png",
      'trainer': 'Jaydon Kenter',
      'duration': '30 sec',
      'calories': '50 kcal',
      'exercises': [
        {
          "key": "push_up",
          "name": "Push Up",
          "duration": "00:30",
          "image": "assets/images/pushup.png",
          "type": "training"
        }
      ]
    },
    {
      'title': 'Chest Press Pulse',
      'key': 'chest_press_pulse',
      'image': 'assets/images/chest_press_pulse.png',
      'trainer': 'Emma Stone',
      'duration': '30 sec',
      'calories': '45 kcal',
      'exercises': [
        {
          "key": "chest_press_pulse",
          "name": "Chest Press Pulse",
          "duration": "00:30",
          "image": "assets/images/chest_press_pulse.png",
          "type": "training"
        }
      ]
    },
    {
      'title': 'Jumping Jacks',
      'key': 'jumping_jacks',
      'image': 'assets/images/jumping_jacks.png',
      'trainer': 'Emma Stone',
      'duration': '30 sec',
      'calories': '45 kcal',
      'exercises': [
        {
          "key": "jumping_jacks",
          "name": "Jumping Jacks",
          "duration": "00:30",
          "image": "assets/images/jumping_jacks.png",
          "type": "training"
        }
      ]
    },
    {
      'title': 'Plank Hold',
      'key': 'plank',
      'image': 'assets/images/plank.png',
      'trainer': 'Priya Mehta',
      'duration': '30 sec',
      'calories': '30 kcal',
      'exercises': [
        {
          "key": "plank",
          "name": "Plank Hold",
          "duration": "00:30",
          "image": "assets/images/plank.png",
          "type": "training"
        }
      ]
    },
    {
      'title': 'Mountain Climbers',
      'key': 'mountain_climber',
      'image': 'assets/images/mountain_climber.png',
      'trainer': 'Emma Stone',
      'duration': '30 sec',
      'calories': '65 kcal',
      'exercises': [
        {
          "key": "mountain_climber",
          "name": "Mountain Climbers",
          "duration": "00:30",
          "image": 'assets/images/mountain_climber.png',
          "type": "training"
        }
      ]
    },
    {
      'title': 'Squats',
      'key': 'squats',
      'image': 'assets/images/squats.png',
      'trainer': 'Garp Walk',
      'duration': '30 sec',
      'calories': '40 kcal',
      'exercises': [
        {
          "key": "squats",
          "name": "Squats",
          "duration": "00:30",
          "image": 'assets/images/squats.png',
          "type": "training"
        }
      ]
    },
    {
      'title': 'Reverse Crunches',
      'key': 'reverse_crunches',
      'image': 'assets/images/reverse_crunches.png',
      'trainer': 'Jaydon Kenter',
      'duration': '30 sec',
      'calories': '55 kcal',
      'exercises': [
        {
          "key": "reverse_crunches",
          "name": "Reverse Crunches",
          "duration": "00:30",
          "image": 'assets/images/reverse_crunches.png',
          "type": "training"
        }
      ]
    },
    {
      'title': 'Side Lying Floor Stretch Left',
      'key': 'side_lying_floor_stretch_left',
      'image': 'assets/images/side_lying_floor_stretch_left.png',
      'trainer': 'Priya Mehta',
      'duration': '30 sec',
      'calories': '25 kcal',
      'exercises': [
        {
          "key": "side_lying_floor_stretch_left",
          "name": "Side Lying Floor Stretch Left",
          "duration": "00:30",
          "image": 'assets/images/side_lying_floor_stretch_left.png',
          "type": "training"
        }
      ]
    },
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? Colors.white : Colors.black87;
    final languageProvider = Provider.of<LanguageProvider>(context);
    // Show only 3 or all 10
    final visibleWorkouts = _showAll ? _allWorkouts : _allWorkouts.take(3).toList();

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

              // TABLE CALENDAR
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Theme.of(context).cardColor,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: TableCalendar(
                  locale: languageProvider.languageCode,
                  firstDay: DateTime.utc(2024, 1, 1),
                  lastDay: DateTime.utc(2030, 12, 31),
                  focusedDay: _focusedDay,
                  calendarFormat: _calendarFormat,
                  availableCalendarFormats: const {
                    CalendarFormat.week: 'Week',
                    CalendarFormat.month: 'Month',
                  },
                  selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
                  onDaySelected: (selectedDay, focusedDay) {
                    setState(() {
                      _selectedDay = selectedDay;
                      _focusedDay = focusedDay;
                    });
                  },
                  onHeaderTapped: (focusedDay) {
                    setState(() {
                      _calendarFormat =
                          _calendarFormat == CalendarFormat.week
                              ? CalendarFormat.month
                              : CalendarFormat.week;
                    });
                  },
                  calendarStyle: CalendarStyle(
                    todayDecoration: const BoxDecoration(
                      color: Colors.cyan,
                      shape: BoxShape.circle,
                    ),
                    selectedDecoration: const BoxDecoration(
                      color: Colors.orange,
                      shape: BoxShape.circle,
                    ),
                    defaultTextStyle: TextStyle(color: textColor),
                    weekendTextStyle: TextStyle(color: textColor),
                  ),
                  headerStyle: HeaderStyle(
                    formatButtonVisible: false,
                    titleCentered: true,
                    titleTextStyle: TextStyle(
                      color: textColor,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                    leftChevronIcon: Icon(Icons.chevron_left, color: textColor),
                    rightChevronIcon: Icon(Icons.chevron_right, color: textColor),
                  ),
                  daysOfWeekStyle: DaysOfWeekStyle(
                    weekdayStyle: TextStyle(color: isDark ? Colors.white70 : Colors.black54),
                    weekendStyle: TextStyle(color: isDark ? Colors.white70 : Colors.black54),
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // TODAY'S SESSION HEADER
              Text(
                languageProvider.translate('today_session'),
                style: TextStyle(
                  color: textColor,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 14),

              // HORIZONTAL SCROLLABLE SESSION CARDS
              SizedBox(
                height: 200,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    SessionCard(
                      day: "Day 1",
                      title: languageProvider.translate('strength'),
                      trainer: "Jaydon Kenter",
                      duration: "25 min",
                      calories: "530 kcal",
                      imagePath: "assets/images/strength.jpg",
                      gradientColors: const [Color(0xFF2C2C3E), Color(0xFF1A1A2E)],
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => WorkoutDetailsPage(
                              day: "Day 1",
                              title: languageProvider.translate('full_body_workout'),
                              calories: "345 Kcal",
                              duration: "20 min",
                              imagePath: "assets/images/strength.jpg",
                              trainer: "Jaydon Kenter",
                              exercises: [
                                {
                                  "key": "punches",
                                  "name": languageProvider.translate('punches'),
                                  "duration": "00:30",
                                  "image": "assets/images/punches.png",
                                  "type": "training"
                                },
                                {
                                  "key": "chest_press_pulse",
                                  "name": languageProvider.translate('chest_press_pulse'),
                                  "duration": "00:30",
                                  "image": "assets/images/chest_press_pulse.png",
                                  "type": "training"
                                },
                                {
                                  "key": "knee_push_ups",
                                  "name": languageProvider.translate('knee_push_ups'),
                                  "duration": "00:30",
                                  "image": "assets/images/knee_pushups.png",
                                  "type": "training"
                                },
                                {
                                  "key": "box_push_ups",
                                  "name": languageProvider.translate('box_push_ups'),
                                  "duration": "00:30",
                                  "image": "assets/images/box_pushups.png",
                                  "type": "training"
                                },
                                {
                                  "key": "modified_push_up_low_hold",
                                  "name": languageProvider.translate('modified_push_up_low_hold'),
                                  "duration": "00:30",
                                  "image": "assets/images/modified_pushup_low_hold.png",
                                  "type": "training"
                                },
                                {
                                  "key": "side_lying_floor_stretch_left",
                                  "name": languageProvider.translate('side_lying_floor_stretch_left'),
                                  "duration": "00:30",
                                  "image": "assets/images/side_lying_floor_stretch_left.png",
                                  "type": "cooldown"
                                },
                                {
                                  "key": "side_lying_floor_stretch_right",
                                  "name": languageProvider.translate('side_lying_floor_stretch_right'),
                                  "duration": "00:30",
                                  "image": "assets/images/side_lying_floor_stretch_right.png",
                                  "type": "cooldown"
                                },
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                    const SizedBox(width: 12),
                    SessionCard(
                      day: "Day 2",
                      title: languageProvider.translate('cardio'),
                      trainer: "Emma Stone",
                      duration: "30 min",
                      calories: "420 kcal",
                      imagePath: 'assets/images/OIP.jpg',
                      gradientColors: const [Color(0xFF1B3A2D), Color(0xFF0D1F17)],
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => WorkoutDetailsPage(
                              day: "Day 2",
                              title: languageProvider.translate('cardio'),
                              calories: "420 kcal",
                              duration: "30 min",
                              imagePath: "assets/images/OIP.jpg",
                              trainer: "Emma Stone",
                              exercises: [
                                {
                                  "key": "mountain_climber",
                                  "name": languageProvider.translate('mountain_climber'),
                                  "duration": "00:30",
                                  "image": "assets/images/mountain_climber.png",
                                  "type": "training"
                                },
                                {
                                  "key": "squats",
                                  "name": languageProvider.translate('squats'),
                                  "duration": "x16",
                                  "image": "assets/images/squats.png",
                                  "type": "training"
                                },
                                {
                                  "key": "high_stepping",
                                  "name": languageProvider.translate('high_stepping'),
                                  "duration": "00:30",
                                  "image": "assets/images/high_stepping.png",
                                  "type": "training"
                                },
                                {
                                  "key": "reverse_crunches",
                                  "name": languageProvider.translate('reverse_crunches'),
                                  "duration": "x16",
                                  "image": "assets/images/reverse_crunches.png",
                                  "type": "training"
                                },
                                {
                                  "key": "push_ups",
                                  "name": languageProvider.translate('push_ups'),
                                  "duration": "x10",
                                  "image": "assets/images/pushup.png",
                                  "type": "training"
                                },
                                {
                                  "key": "plank",
                                  "name": languageProvider.translate('plank'),
                                  "duration": "00:30",
                                  "image": "assets/images/plank.png",
                                  "type": "training"
                                },
                                {
                                  "key": "cobra_stretch",
                                  "name": languageProvider.translate('cobra_stretch'),
                                  "duration": "00:30",
                                  "image": "assets/images/cobra_stretch.png",
                                  "type": "cooldown"
                                },
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                    const SizedBox(width: 12),
                    SessionCard(
                      day: "Day 3",
                      title: languageProvider.translate('yoga'),
                      trainer: "Priya Mehta",
                      duration: "40 min",
                      calories: "200 kcal",
                      imagePath: 'assets/images/yoga.jpg',
                      gradientColors: const [Color(0xFF2D1B4E), Color(0xFF1A0D2E)],
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => WorkoutDetailsPage(
                              day: "Day 3",
                              title: languageProvider.translate('yoga'),
                              calories: "200 kcal",
                              duration: "40 min",
                              imagePath: "assets/images/yoga.jpg",
                              trainer: "Priya Mehta",
                              exercises: [
                                {
                                  "key": "lotus_pose",
                                  "name": languageProvider.translate('lotus_pose'),
                                  "duration": "00:30",
                                  "image": "assets/images/lotus_pose.png",
                                  "type": "training"
                                },
                                {
                                  "key": "butterfly_pose",
                                  "name": languageProvider.translate('butterfly_pose'),
                                  "duration": "00:30",
                                  "image": "assets/images/lotus_pose.png",
                                  "type": "training"
                                },
                                {
                                  "key": "hero_pose",
                                  "name": languageProvider.translate('hero_pose'),
                                  "duration": "00:30",
                                  "image": "assets/images/lotus_pose.png",
                                  "type": "training"
                                },
                                {
                                  "key": "firelog_pose",
                                  "name": languageProvider.translate('firelog_pose'),
                                  "duration": "00:30",
                                  "image": "assets/images/yoga_stretch.png",
                                  "type": "training"
                                },
                                {
                                  "key": "cobra_stretch",
                                  "name": languageProvider.translate('cobra_stretch'),
                                  "duration": "00:30",
                                  "image": "assets/images/cobra_stretch.png",
                                  "type": "training"
                                },
                                {
                                  "key": "yoga_stretch",
                                  "name": languageProvider.translate('yoga_stretch'),
                                  "duration": "00:30",
                                  "image": "assets/images/yoga_stretch.png",
                                  "type": "training"
                                },
                                {
                                  "key": "easy_pose",
                                  "name": languageProvider.translate('easy_pose'),
                                  "duration": "00:30",
                                  "image": "assets/images/yoga_stretch.png",
                                  "type": "cooldown"
                                },
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                    const SizedBox(width: 12),
                    SessionCard(
                      day: "Day 4",
                      title: languageProvider.translate('boxing'),
                      trainer: "Marcus Lee",
                      duration: "35 min",
                      calories: "610 kcal",
                      imagePath: "assets/images/boxing.jpg",
                      gradientColors: const [Color(0xFF3E1B1B), Color(0xFF1F0D0D)],
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => WorkoutDetailsPage(
                              day: "Day 4",
                              title: languageProvider.translate('boxing'),
                              calories: "610 kcal",
                              duration: "35 min",
                              imagePath: "assets/images/boxing.jpg",
                              trainer: "Marcus Lee",
                              exercises: [
                                {
                                  "key": "burpees",
                                  "name": languageProvider.translate('burpees'),
                                  "duration": "00:30",
                                  "image": "assets/images/jumping_jacks.png",
                                  "type": "training"
                                },
                                {
                                  "key": "push_up",
                                  "name": languageProvider.translate('push_up'),
                                  "duration": "00:30",
                                  "image": "assets/images/pushup.png",
                                  "type": "training"
                                },
                                {
                                  "key": "punches",
                                  "name": languageProvider.translate('punches'),
                                  "duration": "00:30",
                                  "image": "assets/images/punches.png",
                                  "type": "training"
                                },
                                {
                                  "key": "jumping_jacks",
                                  "name": languageProvider.translate('jumping_jacks'),
                                  "duration": "00:30",
                                  "image": "assets/images/jumping_jacks.png",
                                  "type": "training"
                                },
                                {
                                  "key": "plank",
                                  "name": languageProvider.translate('plank'),
                                  "duration": "00:30",
                                  "image": "assets/images/plank.png",
                                  "type": "training"
                                },
                                {
                                  "key": "chest_press_pulse",
                                  "name": languageProvider.translate('chest_press_pulse'),
                                  "duration": "00:30",
                                  "image": "assets/images/chest_press_pulse.png",
                                  "type": "training"
                                },
                                {
                                  "key": "side_lying_floor_stretch_left",
                                  "name": languageProvider.translate('side_lying_floor_stretch_left'),
                                  "duration": "00:30",
                                  "image": "assets/images/side_lying_floor_stretch_left.png",
                                  "type": "cooldown"
                                },
                                {
                                  "key": "side_lying_floor_stretch_right",
                                  "name": languageProvider.translate('side_lying_floor_stretch_right'),
                                  "duration": "00:30",
                                  "image": "assets/images/side_lying_floor_stretch_right.png",
                                  "type": "cooldown"
                                },
                              ],
                            ),
                          ),
                        );
                      },
                    ),

                  ],
                ),
              ),

              const SizedBox(height: 24),

              // BODY FOCUS HEADER
              Text(
                "Body focus",
                style: TextStyle(
                  color: textColor,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 14),

              // BODY FOCUS GRID
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 1.3,
                children: [
                  _buildBodyFocusCard(
                    context,
                    "Chest",
                    imagePath: "assets/images/chest_focus_icon.jpg",
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const BodyFocusWorkoutPage(focusName: "Chest"),
                      ),
                    ),
                  ),
                  _buildBodyFocusCard(
                    context,
                    "Arm & Shoulder",
                    imagePath: "assets/images/arm_focus_icon.jpg",
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const BodyFocusWorkoutPage(focusName: "Arm & Shoulder"),
                      ),
                    ),
                  ),
                  _buildBodyFocusCard(
                    context,
                    "Butt & Leg",
                    imagePath: "assets/images/leg_focus_icon.jpg",
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const BodyFocusWorkoutPage(focusName: "Butt & Leg"),
                      ),
                    ),
                  ),
                  _buildBodyFocusCard(
                    context,
                    "Six pack",
                    imagePath: "assets/images/abs_focus_icon.jpg",
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const BodyFocusWorkoutPage(focusName: "Six pack"),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // WORKOUTS HEADER
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    languageProvider.translate('workouts'),
                    style: TextStyle(
                      color: textColor,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        _showAll = !_showAll;
                      });
                    },
                    child: Text(
                      _showAll ? languageProvider.translate('show_less') : languageProvider.translate('see_all'),
                      style: const TextStyle(
                        color: Colors.orange,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 14),

              // WORKOUTS LIST
              ...visibleWorkouts.map((workout) => RecommendedWorkoutTile(
                    title: workout['title'] ?? languageProvider.translate(workout['key']!),
                    imagePath: workout['image']!,
                    subtitle: "${workout['duration']} • ${workout['trainer']}",
                    onTap: () {
                      showModalBottomSheet(
                        context: context,
                        isScrollControlled: true,
                        backgroundColor: Colors.transparent,
                        builder: (context) => ExerciseDetailsSheet(
                          exercises: List<Map<String, String>>.from(
                            (workout['exercises'] as List).map(
                              (e) => Map<String, String>.from(e as Map),
                            ),
                          ),
                          initialIndex: 0,
                        ),
                      );
                    },
                  )),

              const SizedBox(height: 25),

              // START BUTTON
              SizedBox(
                width: double.infinity,
                height: 60,
                child: ElevatedButton(
                  onPressed: () {
                    final allExercises = _allWorkouts.expand((w) => w['exercises'] as List).toList();
                    final exercisesList = List<Map<String, String>>.from(
                      allExercises.map((e) => Map<String, String>.from(e as Map)),
                    );
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => WorkoutStartPage(
                          customExercises: exercisesList,
                        ),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  child: Text(
                    languageProvider.translate('start_workout_caps'),
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBodyFocusCard(
    BuildContext context,
    String title, {
    CustomPainter? painter,
    String? imagePath,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          gradient: const LinearGradient(
            colors: [Color(0xFF25334E), Color(0xFF1B2436)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Stack(
          children: [
            // Icon Painter or Image
            Center(
              child: Padding(
                padding: const EdgeInsets.only(bottom: 20),
                child: imagePath != null
                    ? ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: Image.asset(
                          imagePath,
                          width: 80,
                          height: 80,
                          fit: BoxFit.contain,
                        ),
                      )
                    : painter != null
                        ? CustomPaint(
                            size: const Size(80, 80),
                            painter: painter,
                          )
                        : const SizedBox(width: 80, height: 80),
              ),
            ),
            // Text bottom-left
            Positioned(
              bottom: 16,
              left: 16,
              child: Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ──────────────────────────────────────────────
// RECOMMENDED WORKOUT TILE
// ──────────────────────────────────────────────
class RecommendedWorkoutTile extends StatelessWidget {
  final String title;
  final String imagePath;
  final String subtitle;
  final VoidCallback onTap;

  const RecommendedWorkoutTile({
    super.key,
    required this.title,
    required this.imagePath,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Row(
          children: [
            // Thumbnail image
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                imagePath,
                width: 64,
                height: 64,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    color: isDark ? Colors.white10 : Colors.black12,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    Icons.fitness_center,
                    color: isDark ? Colors.cyanAccent : Colors.cyan,
                    size: 30,
                  ),
                ),
              ),
            ),

            const SizedBox(width: 14),

            // Title & meta
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      color: isDark ? Colors.white : Colors.black87,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      color: Colors.grey,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),

            Icon(Icons.chevron_right, color: isDark ? Colors.white38 : Colors.black38, size: 24),
          ],
        ),
      ),
    );
  }
}

// ──────────────────────────────────────────────
// SESSION CARD
// ──────────────────────────────────────────────
class SessionCard extends StatelessWidget {
  final String day;
  final String title;
  final String trainer;
  final String duration;
  final String calories;
  final List<Color> gradientColors;
  final String imagePath;
  final VoidCallback? onTap;

  const SessionCard({
    super.key,
    required this.day,
    required this.title,
    required this.trainer,
    required this.duration,
    required this.calories,
    required this.gradientColors,
    required this.imagePath,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 260,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.white10),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),

        child: Stack(
          children: [
            if (imagePath.isNotEmpty)
              Positioned.fill(
                child: Image.asset(
                  imagePath,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: gradientColors,
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                  ),
                ),
              )
            else
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: gradientColors,
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                ),
              ),

            Positioned.fill(
              child: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.transparent, Color(0xCC000000)],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      day,
                      style: const TextStyle(color: Colors.white70, fontSize: 13),
                    ),
                  ),
                  const Spacer(),
                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    trainer,
                    style: const TextStyle(color: Colors.white54, fontSize: 13),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      const Icon(Icons.access_time, color: Colors.white54, size: 15),
                      const SizedBox(width: 4),
                      Text(duration,
                          style: const TextStyle(color: Colors.white70, fontSize: 13)),
                      const SizedBox(width: 14),
                      const Icon(Icons.bolt, color: Colors.yellowAccent, size: 15),
                      const SizedBox(width: 4),
                      Text(calories,
                          style: const TextStyle(color: Colors.white70, fontSize: 13)),
                      const Spacer(),
                      Container(
                        width: 36,
                        height: 36,
                        decoration: const BoxDecoration(
                          color: Color(0xFFB5FF5A),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.play_arrow,
                            color: Colors.black, size: 20),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

}

// ──────────────────────────────────────────────
// CATEGORY CHIP
// ──────────────────────────────────────────────
class CategoryChip extends StatelessWidget {
  final String label;
  final bool isSelected;

  const CategoryChip({super.key, required this.label, this.isSelected = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        color: isSelected ? Colors.cyanAccent : const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: isSelected ? Colors.cyanAccent : Colors.white24,
        ),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: isSelected ? Colors.black : Colors.white70,
          fontWeight: FontWeight.w600,
          fontSize: 13,
        ),
      ),
    );
  }
}

// ──────────────────────────────────────────────
// STAT CARD
// ──────────────────────────────────────────────
class StatCard extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;
  final Color color;

  const StatCard({
    super.key,
    required this.icon,
    required this.value,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 105,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Icon(icon, color: color),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(label, style: const TextStyle(color: Colors.white60)),
        ],
      ),
    );
  }
}

// ──────────────────────────────────────────────
// EXERCISE TILE
// ──────────────────────────────────────────────
class ExerciseTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const ExerciseTile({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.cyanAccent, size: 30),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(subtitle, style: const TextStyle(color: Colors.white60)),
              ],
            ),
          ),
          const Icon(Icons.arrow_forward_ios, color: Colors.white38, size: 18),
        ],
      ),
    );
  }
}

// ──────────────────────────────────────────────
// CUSTOM BODY FOCUS PAINTERS
// ──────────────────────────────────────────────

class ChestIconPainter extends CustomPainter {
  const ChestIconPainter();
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.85)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final fillPaint = Paint()
      ..color = Colors.white.withOpacity(0.15)
      ..style = PaintingStyle.fill;

    final path = Path();
    // Neck base
    path.moveTo(size.width * 0.35, size.height * 0.25);
    path.quadraticBezierTo(size.width * 0.5, size.height * 0.33, size.width * 0.65, size.height * 0.25);
    
    // shoulders outline
    path.lineTo(size.width * 0.82, size.height * 0.3);
    path.quadraticBezierTo(size.width * 0.88, size.height * 0.45, size.width * 0.78, size.height * 0.55);
    
    path.moveTo(size.width * 0.18, size.height * 0.3);
    path.quadraticBezierTo(size.width * 0.12, size.height * 0.45, size.width * 0.22, size.height * 0.55);
    
    // Left chest plate
    final leftPec = Path();
    leftPec.moveTo(size.width * 0.25, size.height * 0.38);
    leftPec.quadraticBezierTo(size.width * 0.36, size.height * 0.34, size.width * 0.48, size.height * 0.42);
    leftPec.quadraticBezierTo(size.width * 0.46, size.height * 0.63, size.width * 0.28, size.height * 0.6);
    leftPec.quadraticBezierTo(size.width * 0.22, size.height * 0.5, size.width * 0.25, size.height * 0.38);
    canvas.drawPath(leftPec, fillPaint);
    canvas.drawPath(leftPec, paint);

    // Right chest plate
    final rightPec = Path();
    rightPec.moveTo(size.width * 0.75, size.height * 0.38);
    rightPec.quadraticBezierTo(size.width * 0.64, size.height * 0.34, size.width * 0.52, size.height * 0.42);
    rightPec.quadraticBezierTo(size.width * 0.54, size.height * 0.63, size.width * 0.72, size.height * 0.6);
    rightPec.quadraticBezierTo(size.width * 0.78, size.height * 0.5, size.width * 0.75, size.height * 0.38);
    canvas.drawPath(rightPec, fillPaint);
    canvas.drawPath(rightPec, paint);
    
    // Rib cage sides
    path.moveTo(size.width * 0.26, size.height * 0.6);
    path.lineTo(size.width * 0.3, size.height * 0.75);
    path.lineTo(size.width * 0.7, size.height * 0.75);
    path.lineTo(size.width * 0.74, size.height * 0.6);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class ArmIconPainter extends CustomPainter {
  const ArmIconPainter();
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.85)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final fillPaint = Paint()
      ..color = Colors.white.withOpacity(0.15)
      ..style = PaintingStyle.fill;

    final path = Path();
    // Shoulder joint
    path.moveTo(size.width * 0.2, size.height * 0.6);
    // Bicep curve
    path.quadraticBezierTo(size.width * 0.35, size.height * 0.25, size.width * 0.6, size.height * 0.3);
    // Forearm / Fist curve
    path.quadraticBezierTo(size.width * 0.82, size.height * 0.18, size.width * 0.82, size.height * 0.4);
    // Forearm inside curve
    path.quadraticBezierTo(size.width * 0.7, size.height * 0.6, size.width * 0.48, size.height * 0.52);
    // Inside elbow crease / tricep
    path.quadraticBezierTo(size.width * 0.35, size.height * 0.72, size.width * 0.2, size.height * 0.6);
    path.close();

    canvas.drawPath(path, fillPaint);
    canvas.drawPath(path, paint);

    // Bicep definition line
    final bicepLine = Path();
    bicepLine.moveTo(size.width * 0.45, size.height * 0.33);
    bicepLine.quadraticBezierTo(size.width * 0.54, size.height * 0.42, size.width * 0.5, size.height * 0.5);
    canvas.drawPath(bicepLine, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class LegIconPainter extends CustomPainter {
  const LegIconPainter();
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.85)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final fillPaint = Paint()
      ..color = Colors.white.withOpacity(0.15)
      ..style = PaintingStyle.fill;

    final path = Path();
    // Waist/Hip
    path.moveTo(size.width * 0.45, size.height * 0.15);
    // Glute/Butt curve
    path.quadraticBezierTo(size.width * 0.3, size.height * 0.38, size.width * 0.45, size.height * 0.52);
    // Thigh back curve
    path.lineTo(size.width * 0.48, size.height * 0.68);
    // Calf curve
    path.quadraticBezierTo(size.width * 0.38, size.height * 0.82, size.width * 0.52, size.height * 0.9);
    // Foot
    path.lineTo(size.width * 0.68, size.height * 0.9);
    // Shin curve
    path.lineTo(size.width * 0.6, size.height * 0.78);
    // Knee curve
    path.lineTo(size.width * 0.65, size.height * 0.58);
    // Quad/Thigh front
    path.quadraticBezierTo(size.width * 0.56, size.height * 0.35, size.width * 0.52, size.height * 0.15);
    path.close();

    canvas.drawPath(path, fillPaint);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class AbsIconPainter extends CustomPainter {
  const AbsIconPainter();
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.85)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final fillPaint = Paint()
      ..color = Colors.white.withOpacity(0.15)
      ..style = PaintingStyle.fill;

    // Draw outer body lines (waist curve)
    final bodyPath = Path();
    bodyPath.moveTo(size.width * 0.2, size.height * 0.15);
    bodyPath.quadraticBezierTo(size.width * 0.32, size.height * 0.5, size.width * 0.25, size.height * 0.85);
    
    bodyPath.moveTo(size.width * 0.8, size.height * 0.15);
    bodyPath.quadraticBezierTo(size.width * 0.68, size.height * 0.5, size.width * 0.75, size.height * 0.85);
    
    canvas.drawPath(bodyPath, paint);

    // Draw 6 pack rectangles
    double packWidth = size.width * 0.13;
    double packHeight = size.height * 0.12;
    double startY = size.height * 0.28;
    double gapY = size.height * 0.04;
    double leftX = size.width * 0.34;
    double rightX = size.width * 0.53;

    for (int i = 0; i < 3; i++) {
      double y = startY + i * (packHeight + gapY);
      
      // Left ab
      final leftAb = RRect.fromRectAndRadius(
        Rect.fromLTWH(leftX, y, packWidth, packHeight),
        const Radius.circular(4),
      );
      canvas.drawRRect(leftAb, fillPaint);
      canvas.drawRRect(leftAb, paint);

      // Right ab
      final rightAb = RRect.fromRectAndRadius(
        Rect.fromLTWH(rightX, y, packWidth, packHeight),
        const Radius.circular(4),
      );
      canvas.drawRRect(rightAb, fillPaint);
      canvas.drawRRect(rightAb, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}