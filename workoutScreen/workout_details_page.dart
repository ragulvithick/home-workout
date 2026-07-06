import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:home_app/language_provider.dart';
import 'package:home_app/workoutScreen/workout_start_page.dart';

class WorkoutDetailsPage extends StatelessWidget {
  final String? day;
  final String title;
  final String calories;
  final String duration;
  final String imagePath;
  final String trainer;
  final List<Map<String, String>> exercises;

  const WorkoutDetailsPage({
    super.key,
    this.day,
    required this.title,
    required this.calories,
    required this.duration,
    required this.imagePath,
    required this.trainer,
    required this.exercises,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final languageProvider = Provider.of<LanguageProvider>(context);

    // Color theme overrides
    final backgroundColor = isDark ? const Color(0xFF121212) : const Color(0xFFF8F9FA);
    final cardBackgroundColor = isDark ? const Color(0xFF1E1E1E) : Colors.white;
    final textColor = isDark ? Colors.white : Colors.black87;
    final subtitleColor = isDark ? Colors.white54 : Colors.black54;

    if (day != null) {
      final trainingExercises = exercises.where((e) => e['type'] == 'training' || e['type'] == null).toList();
      final cooldownExercises = exercises.where((e) => e['type'] == 'cooldown').toList();

      return Scaffold(
        backgroundColor: backgroundColor,
        appBar: AppBar(
          backgroundColor: isDark ? const Color(0xFF121212) : Colors.white,
          elevation: 0,
          leading: IconButton(
            icon: Icon(Icons.arrow_back, color: textColor),
            onPressed: () => Navigator.pop(context),
          ),
          title: Text(
            day!,
            style: TextStyle(
              color: textColor,
              fontWeight: FontWeight.bold,
              fontSize: 22,
            ),
          ),
          actions: [
            IconButton(
              icon: Icon(Icons.more_vert, color: textColor),
              onPressed: () {},
            ),
          ],
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(1.0),
            child: Divider(
              height: 1,
              thickness: 0.5,
              color: isDark ? Colors.white10 : Colors.black12,
            ),
          ),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Workout banner image card
              Container(
                height: 180,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  image: DecorationImage(
                    image: AssetImage(imagePath),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.black.withOpacity(0.1),
                        Colors.black.withOpacity(0.7),
                      ],
                    ),
                  ),
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "Trainer: $trainer",
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: Colors.white24,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              children: [
                                const Icon(Icons.bolt, color: Colors.yellow, size: 14),
                                const SizedBox(width: 4),
                                Text(
                                  calories,
                                  style: const TextStyle(color: Colors.white, fontSize: 12),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: Colors.white24,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              children: [
                                const Icon(Icons.access_time, color: Colors.white, size: 14),
                                const SizedBox(width: 4),
                                Text(
                                  duration,
                                  style: const TextStyle(color: Colors.white, fontSize: 12),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              if (trainingExercises.isNotEmpty) ...[
                Text(
                  languageProvider.translate('training'),
                  style: TextStyle(
                    color: textColor,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  padding: EdgeInsets.zero,
                  itemCount: trainingExercises.length,
                  separatorBuilder: (context, index) => Divider(
                    height: 24,
                    thickness: 0.5,
                    color: isDark ? Colors.white10 : Colors.black12,
                  ),
                  itemBuilder: (context, index) {
                    final item = trainingExercises[index];
                    return _buildCleanExerciseTile(context, item, textColor, subtitleColor, isDark);
                  },
                ),
                const SizedBox(height: 24),
              ],
              if (cooldownExercises.isNotEmpty) ...[
                Text(
                  languageProvider.translate('cooldown'),
                  style: TextStyle(
                    color: textColor,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  padding: EdgeInsets.zero,
                  itemCount: cooldownExercises.length,
                  separatorBuilder: (context, index) => Divider(
                    height: 24,
                    thickness: 0.5,
                    color: isDark ? Colors.white10 : Colors.black12,
                  ),
                  itemBuilder: (context, index) {
                    final item = cooldownExercises[index];
                    return _buildCleanExerciseTile(context, item, textColor, subtitleColor, isDark);
                  },
                ),
                const SizedBox(height: 30),
              ],
              const SizedBox(height: 10),
              // START WORKOUT BUTTON
              SizedBox(
                width: double.infinity,
                height: 60,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => WorkoutStartPage(customExercises: exercises),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFDFFF3E),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: Text(
                    languageProvider.translate('start_workout_caps'),
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: backgroundColor,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // TOP BANNER IMAGE PORTION
            Stack(
              children: [
                // Background image
                Container(
                  height: MediaQuery.of(context).size.height * 0.46,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.only(
                      bottomLeft: Radius.circular(30),
                      bottomRight: Radius.circular(30),
                    ),
                    image: DecorationImage(
                      image: AssetImage(imagePath),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                // Dark overlay gradient for readable text on any background
                Container(
                  height: MediaQuery.of(context).size.height * 0.46,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.only(
                      bottomLeft: Radius.circular(30),
                      bottomRight: Radius.circular(30),
                    ),
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.black.withOpacity(0.35),
                        Colors.black.withOpacity(0.2),
                        Colors.black.withOpacity(0.85),
                      ],
                    ),
                  ),
                ),
                // Back Button & Content
                Positioned.fill(
                  child: SafeArea(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Back Button
                          GestureDetector(
                            onTap: () => Navigator.pop(context),
                            child: Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.2),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.arrow_back,
                                color: Colors.white,
                                size: 24,
                              ),
                            ),
                          ),
                          const Spacer(),
                          // Title & Info Chips
                          Text(
                            title,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 32,
                              fontWeight: FontWeight.bold,
                              height: 1.2,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              // Calories Chip
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.15),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Row(
                                  children: [
                                    const Icon(Icons.bolt, color: Colors.yellowAccent, size: 16),
                                    const SizedBox(width: 4),
                                    Text(
                                      calories,
                                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 10),
                              // Duration Chip
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.15),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Row(
                                  children: [
                                    const Icon(Icons.access_time, color: Colors.white, size: 16),
                                    const SizedBox(width: 6),
                                    Text(
                                      duration,
                                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          // Start Workout Button (Pill layout from mockup)
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => WorkoutStartPage(customExercises: exercises),
                                ),
                              );
                            },
                            child: Container(
                              height: 60,
                              decoration: BoxDecoration(
                                color: const Color(0xFFDFFF3E), // Sleek Neon Yellow-Green
                                borderRadius: BorderRadius.circular(30),
                              ),
                              padding: const EdgeInsets.symmetric(horizontal: 24),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Center(
                                      child: Text(
                                        languageProvider.translate('start_workout_caps'),
                                        style: const TextStyle(
                                          color: Colors.black,
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ),
                                  Container(
                                    padding: const EdgeInsets.all(8),
                                    decoration: const BoxDecoration(
                                      color: Colors.black,
                                      shape: BoxShape.circle,
                                    ),
                                    child: const Icon(
                                      Icons.play_arrow,
                                      color: Color(0xFFDFFF3E),
                                      size: 20,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),

            // DOWN CHEVRONS
            Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Icon(
                  Icons.keyboard_double_arrow_down,
                  color: subtitleColor,
                  size: 24,
                ),
              ),
            ),

            // ROUNDS & EXERCISES LIST
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    languageProvider.translate('round_1'),
                    style: TextStyle(
                      color: textColor,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Dynamic exercise builder
                  ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    padding: EdgeInsets.zero,
                    itemCount: exercises.length,
                    separatorBuilder: (context, index) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final item = exercises[index];
                      return Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: cardBackgroundColor,
                          borderRadius: BorderRadius.circular(16),
                          border: isDark 
                              ? Border.all(color: Colors.white.withOpacity(0.05))
                              : Border.all(color: Colors.black.withOpacity(0.05)),
                          boxShadow: isDark ? [] : [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.02),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            // Exercise Thumbnail
                            ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Image.asset(
                                item['image'] ?? "assets/images/strength.jpg",
                                width: 70,
                                height: 70,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) => Container(
                                  width: 70,
                                  height: 70,
                                  color: Colors.grey.shade300,
                                  child: const Icon(Icons.fitness_center, color: Colors.grey),
                                ),
                              ),
                            ),

                            const SizedBox(width: 16),
                            // Text block
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item['name'] ?? "",
                                    style: TextStyle(
                                      color: textColor,
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    item['duration'] ?? "",
                                    style: TextStyle(
                                      color: subtitleColor,
                                      fontSize: 13,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            // Play Button Indicator
                            Container(
                              padding: const EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: isDark ? Colors.white24 : Colors.black26,
                                  width: 1,
                                ),
                              ),
                              child: Icon(
                                Icons.play_arrow,
                                color: isDark ? Colors.white : Colors.black87,
                                size: 18,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCleanExerciseTile(BuildContext context, Map<String, String> item, Color textColor, Color subtitleColor, bool isDark) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        final index = exercises.indexWhere((e) => e['name'] == item['name']);
        if (index != -1) {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            backgroundColor: Colors.transparent,
            builder: (context) => ExerciseDetailsSheet(
              exercises: exercises,
              initialIndex: index,
            ),
          );
        }
      },
      child: Row(
        children: [
          Icon(
            Icons.menu,
            color: isDark ? Colors.white30 : Colors.black26,
            size: 22,
          ),
          const SizedBox(width: 16),
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              item['image'] ?? "assets/images/strength.jpg",
              width: 70,
              height: 70,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(
                width: 70,
                height: 70,
                color: isDark ? Colors.white10 : Colors.grey.shade300,
                child: Icon(Icons.fitness_center, color: isDark ? Colors.white30 : Colors.grey),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item['name'] ?? "",
                  style: TextStyle(
                    color: textColor,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  item['duration'] ?? "",
                  style: TextStyle(
                    color: subtitleColor,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          Icon(
            Icons.swap_horiz,
            color: isDark ? Colors.white38 : Colors.black38,
            size: 24,
          ),
        ],
      ),
    );
  }
}

class ExerciseDetailsSheet extends StatefulWidget {
  final List<Map<String, String>> exercises;
  final int initialIndex;

  const ExerciseDetailsSheet({
    super.key,
    required this.exercises,
    required this.initialIndex,
  });

  @override
  State<ExerciseDetailsSheet> createState() => _ExerciseDetailsSheetState();
}

class _ExerciseDetailsSheetState extends State<ExerciseDetailsSheet> {
  late int currentIndex;
  String selectedTab = "Video";
  int durationInSeconds = 30;
  bool isReps = false;
  int repsCount = 10;

  @override
  void initState() {
    super.initState();
    currentIndex = widget.initialIndex;
    _loadDuration();
  }

  void _loadDuration() {
    final durStr = widget.exercises[currentIndex]['duration'] ?? "00:30";
    if (durStr.startsWith('x')) {
      isReps = true;
      repsCount = int.tryParse(durStr.substring(1)) ?? 10;
    } else {
      isReps = false;
      final parts = durStr.split(':');
      if (parts.length == 2) {
        final mins = int.tryParse(parts[0]) ?? 0;
        final secs = int.tryParse(parts[1]) ?? 0;
        durationInSeconds = mins * 60 + secs;
      } else {
        durationInSeconds = 30;
      }
    }
  }

  String get _durationString {
    final mins = durationInSeconds ~/ 60;
    final secs = durationInSeconds % 60;
    return "${mins.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}";
  }

  static const Map<String, Map<String, dynamic>> _details = {
    'punches': {
      'instructions': "1. Stand with one leg forward and your knees slightly bent in a secure boxing stance.\n\n2. Keep your elbows bent and clench your fists in front of your face to protect your chin.\n\n3. Extend one arm forward rapidly with the palm rotating to face the floor.\n\n4. Pull the arm back quickly to the starting guard position while simultaneously punching with the other arm.\n\n5. Keep your core engaged and twist your hips slightly for power.",
      'focusAreas': ["Shoulders", "Triceps", "Chest"]
    },
    'chest_press_pulse': {
      'instructions': "1. Hold your arms out in front of your chest with elbows bent at a 90-degree angle.\n\n2. Forcefully press your forearms, wrists, and elbows together in front of your face.\n\n3. Maintain this pressing pressure and pulse your arms up and down slightly (about 1-2 inches).\n\n4. Breathe steadily and focus on squeezing your chest muscles throughout the entire movement.",
      'focusAreas': ["Chest", "Shoulders", "Arms"]
    },
    'knee_push_ups': {
      'instructions': "1. Position your hands on the floor slightly wider than shoulder-width, knees resting on the mat.\n\n2. Keep your body in a straight line from your head to your knees, engaging your core.\n\n3. Bending at the elbows, lower your chest slowly toward the floor until your elbows form a 90-degree angle.\n\n4. Push through your palms to return to the starting position. Avoid arching your lower back.",
      'focusAreas': ["Chest", "Triceps", "Shoulders"]
    },
    'box_push_ups': {
      'instructions': "1. Get down on hands and knees in a tabletop position with hands under shoulders.\n\n2. Bending your elbows outward, lower your chest and head toward the floor between your hands.\n\n3. Lower as far as comfortable, keeping your hips bent at 90 degrees like a box.\n\n4. Push back up using your chest and arms to return to tabletop position.",
      'focusAreas': ["Chest", "Shoulders", "Core"]
    },
    'modified_push_up_low_hold': {
      'instructions': "1. Begin in a knee push-up position with a straight line from your head to your knees.\n\n2. Lower your body down until your chest is just a few inches off the floor.\n\n3. Hold this low position stationary, keeping your elbows bent and body completely still.\n\n4. Keep your core braced and focus on deep, controlled breathing during the hold.",
      'focusAreas': ["Chest", "Triceps", "Core"]
    },
    'side_lying_floor_stretch_left': {
      'instructions': "1. Lie on your side on a soft mat with your knees bent at 90 degrees in front of you.\n\n2. Keep your bottom arm straight out on the floor perpendicular to your body.\n\n3. Reach your top arm up and rotate your torso backward, reaching toward the opposite floor.\n\n4. Hold the stretch, breathing deeply to stretch your chest, upper back, and spine.\n\n5. Return to starting position and repeat on the other side.",
      'focusAreas': ["Back", "Shoulders", "Obliques"]
    },
    'side_lying_floor_stretch_right': {
      'instructions': "1. Lie on your side on a soft mat with your knees bent at 90 degrees in front of you.\n\n2. Keep your bottom arm straight out on the floor perpendicular to your body.\n\n3. Reach your top arm up and rotate your torso backward, reaching toward the opposite floor.\n\n4. Hold the stretch, breathing deeply to stretch your chest, upper back, and spine.\n\n5. Return to starting position and repeat on the other side.",
      'focusAreas': ["Back", "Shoulders", "Obliques"]
    },
    'jumping_jacks': {
      'instructions': "1. Stand with your feet together, back straight, and arms resting naturally at your sides.\n\n2. Jump up while spreading your feet outward slightly wider than shoulder-width.\n\n3. Simultaneously swing your arms up in a wide arc until your hands meet above your head.\n\n4. Jump again to return your feet together and lower your arms back to your sides.",
      'focusAreas': ["Cardio", "Calves", "Shoulders"]
    },
    'mountain_climber': {
      'instructions': "1. Start in a high plank position with your hands directly under your shoulders and core tight.\n\n2. Drive your right knee forward toward your chest as far as possible.\n\n3. Switch legs in a quick, explosive running motion, bringing your left knee forward while extending your right leg back.\n\n4. Maintain a flat back and keep your hips low as you alternate legs rapidly.",
      'focusAreas': ["Core", "Cardio", "Shoulders"]
    },
    'bridge': {
      'instructions': "1. Lie flat on your back on a mat with your knees bent and feet flat on the floor.\n\n2. Place your hands flat on the floor beside your hips for stability.\n\n3. Press through your heels to lift your hips toward the ceiling until thighs and torso align.\n\n4. Squeeze your glutes at the top of the bridge and hold for a brief second.\n\n5. Lower your hips back down slowly to touch the mat.",
      'focusAreas': ["Glutes", "Hamstrings", "Lower Back"]
    },
    'crab_walk': {
      'instructions': "1. Sit on the floor with knees bent and feet flat, placing hands behind your hips.\n\n2. Lift your glutes off the floor, supporting your weight on hands and feet.\n\n3. Walk backward or forward by moving your right hand and left foot, then left hand and right foot.\n\n4. Keep your hips elevated and core tight throughout the movement.",
      'focusAreas': ["Arms", "Shoulders", "Glutes"]
    },
    'burpees': {
      'instructions': "1. Begin standing tall, then lower your body into a squat and place hands on the floor.\n\n2. Kick or step both feet back into a push-up position, keeping your body straight.\n\n3. Jump or step your feet back into the squat position.\n\n4. Leap vertically into the air as high as possible, reaching your arms overhead.",
      'focusAreas': ["Full Body", "Cardio", "Legs"]
    },
    'push_up': {
      'instructions': "1. Position your hands slightly wider than shoulder-width, toes on the floor, body straight.\n\n2. Lower your chest toward the floor by bending your elbows, keeping them at a 45-degree angle.\n\n3. Keep your neck neutral and your core tight so your body does not sag.\n\n4. Push back up forcefully to return to the starting position.",
      'focusAreas': ["Chest", "Triceps", "Shoulders"]
    },
    'yoga_stretch': {
      'instructions': "1. Sit comfortably with your legs crossed, keeping your back straight.\n\n2. Reach both arms overhead, extending your fingers toward the ceiling.\n\n3. Take deep, slow breaths, lengthening your spine with each inhale.\n\n4. Keep your shoulders relaxed away from your ears and hold the position.",
      'focusAreas': ["Flexibility", "Back", "Shoulders"]
    },
    'high_stepping': {
      'instructions': "1. Run in place, lifting your knees as high as possible toward your chest with each step.\n\n2. Keep your hands out at waist level to touch your knees.\n\n3. Drive elbows up and down to match the leg motion, keeping the pace brisk.",
      'focusAreas': ["Cardio", "Quads", "Calves"]
    },
    'reverse_crunches': {
      'instructions': "1. Lie on your back with your hands by your sides, palms pressed into the floor.\n\n2. Bend your knees at a 90-degree angle and lift them toward your chest.\n\n3. Contract your abdominal muscles to elevate your hips slightly off the floor.\n\n4. Lower your hips and legs slowly, keeping control and avoiding slamming your lower back.",
      'focusAreas': ["Abs", "Core", "Lower Back"]
    },
    'cobra_stretch': {
      'instructions': "1. Lie face down on the mat with your legs extended straight behind you.\n\n2. Place your hands flat on the mat directly under your shoulders, elbows close to your body.\n\n3. Press down through your hands to lift your chest off the floor, arching your back.\n\n4. Keep your hips pressed to the floor, shoulders down, and look forward or slightly up.",
      'focusAreas': ["Back", "Core", "Abs"]
    },
    'squats': {
      'instructions': "1. Keep your feet shoulder-width apart, toes pointing slightly outward.\n\n2. Lower your hips back and down, keeping chest up, until thighs are parallel to the floor.\n\n3. Press through your heels to return to a standing position.\n\n4. Keep your knees aligned over your toes and your spine neutral.",
      'focusAreas': ["Quads", "Glutes", "Hamstrings"]
    },
    'push_ups': {
      'instructions': "1. Start in a high plank position, hands slightly wider than shoulders, body straight.\n\n2. Lower your chest toward the floor, keeping your elbows at a 45-degree angle.\n\n3. Keep your neck neutral and your core tight so your body does not sag.\n\n4. Push back up forcefully to return to the starting position.",
      'focusAreas': ["Chest", "Triceps", "Shoulders"]
    },
    'plank': {
      'instructions': "1. Place your forearms on the floor with elbows directly under your shoulders.\n\n2. Extend your legs straight behind you, toes tucked, lifting your body off the floor.\n\n3. Maintain a straight line from head to heels, squeezing your abs, glutes, and thighs.\n\n4. Hold this position steadily, breathing smoothly and preventing your hips from sagging.",
      'focusAreas': ["Core", "Glutes", "Abs"]
    },
    'lotus_pose': {
      'instructions': "1. Sit upright on the floor with your legs crossed.\n\n2. Carefully place your right foot on top of your left thigh close to the crease of your hip.\n\n3. Similarly, lift your left foot and place it on top of your right thigh.\n\n4. Keep your hands resting on your knees, palms facing up, fingers in Gyan mudra.\n\n5. Hold the pose, breathe deeply, and keep your spine straight.",
      'focusAreas': ["Flexibility", "Hips", "Mindfulness"]
    },
    'easy_pose': {
      'instructions': "1. Sit comfortably with crossed legs, keeping your spine straight and shoulders relaxed.\n\n2. Place your hands on your knees with palms facing down or up.\n\n3. Close your eyes and focus on slow, deep breaths.\n\n4. Relax your facial muscles and hold the position, maintaining stability.",
      'focusAreas': ["Hips", "Spine", "Mindfulness"]
    },
    'bridge_pose': {
      'instructions': "1. Lie flat on your back on a mat, bend your knees, and place feet flat on the floor.\n\n2. Place your arms flat by your side, palms pressing down.\n\n3. Press your feet into the mat and lift your hips toward the ceiling.\n\n4. Interlace your fingers under your back to deepen the stretch if possible.\n\n5. Hold, breathing deeply, and lower down slowly.",
      'focusAreas': ["Glutes", "Hamstrings", "Spine"]
    },
    'crab_pose': {
      'instructions': "1. Sit with knees bent and feet flat on the floor.\n\n2. Place hands flat behind your hips, fingers pointing forward or outward.\n\n3. Press through your hands and feet to lift your hips toward the ceiling.\n\n4. Keep your hips high and look straight up or slightly back, stretching your shoulders and chest.",
      'focusAreas': ["Arms", "Shoulders", "Core"]
    },
    'butterfly_pose': {
      'instructions': "1. Sit upright on the floor with the soles of your feet touching each other.\n\n2. Hold your feet or ankles firmly with both hands.\n\n3. Gently bounce your knees up and down like the wings of a butterfly.\n\n4. Maintain a straight back, breathe deeply, and feel the stretch in your inner thighs.",
      'focusAreas': ["Hips", "Inner Thighs", "Flexibility"]
    },
    'hero_pose': {
      'instructions': "1. Kneel on the floor with your knees together and feet slightly wider than your hips.\n\n2. Lower your hips down to sit on the floor between your feet. If this is tight, sit on a block.\n\n3. Rest your hands on your thighs, palms facing down.\n\n4. Keep your chest lifted and spine tall, holding the position while breathing slowly.",
      'focusAreas': ["Thighs", "Ankles", "Spine"]
    },
    'firelog_pose': {
      'instructions': "1. Sit on the floor with your knees bent and feet flat.\n\n2. Place your left shin parallel to the front of your mat.\n\n3. Stack your right leg on top, placing your right ankle over your left knee and right knee over left ankle.\n\n4. Fold forward slightly from your hips to deepen the stretch, keeping your spine straight.",
      'focusAreas': ["Hips", "Glutes", "Flexibility"]
    },
  };

  Map<String, dynamic> get _currentExerciseDetails {
    final key = widget.exercises[currentIndex]['key'] ?? "";
    return _details[key] ?? {
      'instructions': "Perform the exercise at a steady pace. Focus on proper form and controlled breathing.",
      'focusAreas': ["Full Body"]
    };
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? Colors.white : Colors.black87;
    final sheetBgColor = isDark ? const Color(0xFF1E1E1E) : Colors.white;

    final exercise = widget.exercises[currentIndex];
    final details = _currentExerciseDetails;

    return Container(
      height: MediaQuery.of(context).size.height * 0.90,
      decoration: BoxDecoration(
        color: sheetBgColor,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
        ),
      ),
      padding: const EdgeInsets.only(top: 10, left: 20, right: 20, bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 5,
              decoration: BoxDecoration(
                color: isDark ? Colors.white24 : Colors.black12,
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
          const SizedBox(height: 15),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  (exercise['name'] ?? "").toUpperCase(),
                  style: TextStyle(
                    color: textColor,
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),

          Container(
            height: MediaQuery.of(context).size.height * 0.30,
            width: double.infinity,
            decoration: BoxDecoration(
              color: isDark ? Colors.white.withOpacity(0.03) : const Color(0xFFF8F9FA),
              borderRadius: BorderRadius.circular(20),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Center(
                child: Image.asset(
                  exercise['image'] ?? "assets/images/strength.jpg",
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) => Container(
                    color: isDark ? Colors.white10 : Colors.grey.shade200,
                    child: Icon(Icons.fitness_center, color: isDark ? Colors.white30 : Colors.grey, size: 80),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 15),

          Container(
            height: 50,
            decoration: BoxDecoration(
              color: isDark ? Colors.white.withOpacity(0.05) : const Color(0xFFF1F3F5),
              borderRadius: BorderRadius.circular(25),
            ),
            padding: const EdgeInsets.all(4),
            child: Row(
              children: [
                _buildTabButton("Video"),
                _buildTabButton("Muscle"),
                _buildTabButton("How to do"),
              ],
            ),
          ),
          const SizedBox(height: 20),

          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        isReps ? "REPETITIONS" : "DURATION",
                        style: const TextStyle(
                          color:Color.fromARGB(255, 6, 178, 226),
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.1,
                        ),
                      ),
                      Row(
                        children: [
                          GestureDetector(
                            onTap: () {
                              if (isReps) {
                                if (repsCount > 1) {
                                  setState(() {
                                    repsCount--;
                                  });
                                }
                              } else {
                                if (durationInSeconds > 10) {
                                  setState(() {
                                    durationInSeconds -= 5;
                                  });
                                }
                              }
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                color: isDark ? Colors.white10 : const Color(0xFFF1F3F5),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                "-",
                                style: TextStyle(
                                  color: textColor,
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Text(
                            isReps ? "x$repsCount" : _durationString,
                            style: TextStyle(
                              color: textColor,
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(width: 16),
                          GestureDetector(
                            onTap: () {
                              if (isReps) {
                                setState(() {
                                  repsCount++;
                                });
                              } else {
                                setState(() {
                                  durationInSeconds += 5;
                                });
                              }
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                color: isDark ? Colors.white10 : const Color(0xFFF1F3F5),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                "+",
                                style: TextStyle(
                                  color: textColor,
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  const Text(
                    "INSTRUCTIONS",
                    style: TextStyle(
                      color: Color(0xFF0052FF),
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.1,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    details['instructions'] ?? "",
                    style: TextStyle(
                      color: textColor,
                      fontSize: 15,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 20),

                  const Text(
                    "FOCUS AREA",
                    style: TextStyle(
                      color: Color(0xFF0052FF),
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.1,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: (details['focusAreas'] as List<String>).map((area) {
                      return Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        decoration: BoxDecoration(
                          color: isDark ? Colors.white.withOpacity(0.08) : const Color(0xFFF1F5F9),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const CircleAvatar(
                              radius: 4,
                              backgroundColor: Color(0xFF0052FF),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              area,
                              style: TextStyle(
                                color: textColor,
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),

          const Divider(height: 30, thickness: 0.5),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                onTap: currentIndex > 0
                    ? () {
                        setState(() {
                          currentIndex--;
                          _loadDuration();
                        });
                      }
                    : null,
                child: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: currentIndex > 0
                        ? (isDark ? Colors.white10 : const Color(0xFFE9ECEF))
                        : (isDark ? Colors.white.withOpacity(0.02) : const Color(0xFFF1F3F5)),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.skip_previous,
                    color: currentIndex > 0 ? const Color(0xFF0052FF) : Colors.grey,
                    size: 20,
                  ),
                ),
              ),
              const SizedBox(width: 10),

              Text(
                "${currentIndex + 1}/${widget.exercises.length}",
                style: TextStyle(
                  color: textColor,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(width: 10),

              GestureDetector(
                onTap: currentIndex < widget.exercises.length - 1
                    ? () {
                        setState(() {
                          currentIndex++;
                          _loadDuration();
                        });
                      }
                    : null,
                child: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: currentIndex < widget.exercises.length - 1
                        ? (isDark ? Colors.white10 : const Color(0xFFE9ECEF))
                        : (isDark ? Colors.white.withOpacity(0.02) : const Color(0xFFF1F3F5)),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.skip_next,
                    color: currentIndex < widget.exercises.length - 1 ? const Color(0xFF0052FF) : Colors.grey,
                    size: 20,
                  ),
                ),
              ),
              const Spacer(),

              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0052FF),
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                ),
                child: const Text(
                  "CLOSE",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTabButton(String tabName) {
    final isActive = selectedTab == tabName;
    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            selectedTab = tabName;
          });
        },
        child: Container(
          decoration: BoxDecoration(
            color: isActive ? const Color(0xFF0052FF) : Colors.transparent,
            borderRadius: BorderRadius.circular(22),
          ),
          alignment: Alignment.center,
          child: Text(
            tabName,
            style: TextStyle(
              color: isActive ? Colors.white : Colors.grey,
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
