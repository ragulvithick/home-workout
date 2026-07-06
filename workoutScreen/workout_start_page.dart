import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:home_app/language_provider.dart';

class WorkoutStartPage extends StatefulWidget {
  final List<Map<String, String>>? customExercises;

  const WorkoutStartPage({super.key, this.customExercises});

  @override
  State<WorkoutStartPage> createState() => _WorkoutStartPageState();
}

class _WorkoutStartPageState extends State<WorkoutStartPage> {
  Timer? timer;

  int currentIndex = 0;
  int seconds = 0;
  int calories = 0;
  int water = 0;
  bool isPaused = false;

  late final List<Map<String, dynamic>> exercisesList;

  final List<Map<String, dynamic>> exercises = [
    {
      "name_key": "push_up",
      "duration": 20,
      "icon": Icons.fitness_center,
      "instruction_key": "pushups_instruction"
    },
    {
      "name_key": "squat",
      "duration": 30,
      "icon": Icons.accessibility_new,
      "instruction_key": "squats_instruction"
    },
    {
      "name_key": "burpees",
      "duration": 25,
      "icon": Icons.directions_run,
      "instruction_key": "burpees_instruction"
    },
    {
      "name_key": "plank",
      "duration": 40,
      "icon": Icons.self_improvement,
      "instruction_key": "plank_instruction"
    },
    {
      "name_key": "jumping_jacks",
      "duration": 30,
      "icon": Icons.sports_gymnastics,
      "instruction_key": "jumping_jacks_instruction"
    },
  ];

  int _parseDurationToSeconds(String durStr) {
    if (durStr.startsWith('x')) {
      final reps = int.tryParse(durStr.substring(1)) ?? 15;
      return (reps * 2).clamp(20, 45);
    }
    final parts = durStr.split(':');
    if (parts.length == 2) {
      final mins = int.tryParse(parts[0]) ?? 0;
      final secs = int.tryParse(parts[1]) ?? 0;
      return mins * 60 + secs;
    }
    return 30;
  }

  String _getInstructionForKey(String key) {
    const details = {
      'punches': "1. Stand with one leg forward and your knees slightly bent in a secure boxing stance.\n\n2. Keep your elbows bent and clench your fists in front of your face to protect your chin.\n\n3. Extend one arm forward rapidly with the palm rotating to face the floor.\n\n4. Pull the arm back quickly to the starting guard position while simultaneously punching with the other arm.\n\n5. Keep your core engaged and twist your hips slightly for power.",
      'chest_press_pulse': "1. Hold your arms out in front of your chest with elbows bent at a 90-degree angle.\n\n2. Forcefully press your forearms, wrists, and elbows together in front of your face.\n\n3. Maintain this pressing pressure and pulse your arms up and down slightly (about 1-2 inches).\n\n4. Breathe steadily and focus on squeezing your chest muscles throughout the entire movement.",
      'knee_push_ups': "1. Position your hands on the floor slightly wider than shoulder-width, knees resting on the mat.\n\n2. Keep your body in a straight line from your head to your knees, engaging your core.\n\n3. Bending at the elbows, lower your chest slowly toward the floor until your elbows form a 90-degree angle.\n\n4. Push through your palms to return to the starting position. Avoid arching your lower back.",
      'box_push_ups': "1. Get down on hands and knees in a tabletop position with hands under shoulders.\n\n2. Bending your elbows outward, lower your chest and head toward the floor between your hands.\n\n3. Lower as far as comfortable, keeping your hips bent at 90 degrees like a box.\n\n4. Push back up using your chest and arms to return to tabletop position.",
      'modified_push_up_low_hold': "1. Begin in a knee push-up position with a straight line from your head to your knees.\n\n2. Lower your body down until your chest is just a few inches off the floor.\n\n3. Hold this low position stationary, keeping your elbows bent and body completely still.\n\n4. Keep your core braced and focus on deep, controlled breathing during the hold.",
      'side_lying_floor_stretch_left': "1. Lie on your side on a soft mat with your knees bent at 90 degrees in front of you.\n\n2. Keep your bottom arm straight out on the floor perpendicular to your body.\n\n3. Reach your top arm up and rotate your torso backward, reaching toward the opposite floor.\n\n4. Hold the stretch, breathing deeply to stretch your chest, upper back, and spine.\n\n5. Return to starting position and repeat on the other side.",
      'side_lying_floor_stretch_right': "1. Lie on your side on a soft mat with your knees bent at 90 degrees in front of you.\n\n2. Keep your bottom arm straight out on the floor perpendicular to your body.\n\n3. Reach your top arm up and rotate your torso backward, reaching toward the opposite floor.\n\n4. Hold the stretch, breathing deeply to stretch your chest, upper back, and spine.\n\n5. Return to starting position and repeat on the other side.",
      'jumping_jacks': "1. Stand with your feet together, back straight, and arms resting naturally at your sides.\n\n2. Jump up while spreading your feet outward slightly wider than shoulder-width.\n\n3. Simultaneously swing your arms up in a wide arc until your hands meet above your head.\n\n4. Jump again to return your feet together and lower your arms back to your sides.",
      'mountain_climber': "1. Start in a high plank position with your hands directly under your shoulders and core tight.\n\n2. Drive your right knee forward toward your chest as far as possible.\n\n3. Switch legs in a quick, explosive running motion, bringing your left knee forward while extending your right leg back.\n\n4. Maintain a flat back and keep your hips low as you alternate legs rapidly.",
      'bridge': "1. Lie flat on your back on a mat with your knees bent and feet flat on the floor.\n\n2. Place your hands flat on the floor beside your hips for stability.\n\n3. Press through your heels to lift your hips toward the ceiling until thighs and torso align.\n\n4. Squeeze your glutes at the top of the bridge and hold for a brief second.\n\n5. Lower your hips back down slowly to touch the mat.",
      'crab_walk': "1. Sit on the floor with knees bent and feet flat, placing hands behind your hips.\n\n2. Lift your glutes off the floor, supporting your weight on hands and feet.\n\n3. Walk backward or forward by moving your right hand and left foot, then left hand and right foot.\n\n4. Keep your hips elevated and core tight throughout the movement.",
      'burpees': "1. Begin standing tall, then lower your body into a squat and place hands on the floor.\n\n2. Kick or step both feet back into a push-up position, keeping your body straight.\n\n3. Jump or step your feet back into the squat position.\n\n4. Leap vertically into the air as high as possible, reaching your arms overhead.",
      'push_up': "1. Position your hands slightly wider than shoulder-width, toes on the floor, body straight.\n\n2. Lower your chest toward the floor by bending your elbows, keeping them at a 45-degree angle.\n\n3. Keep your neck neutral and your core tight so your body does not sag.\n\n4. Push back up forcefully to return to the starting position.",
      'yoga_stretch': "1. Sit comfortably with your legs crossed, keeping your back straight.\n\n2. Reach both arms overhead, extending your fingers toward the ceiling.\n\n3. Take deep, slow breaths, lengthening your spine with each inhale.\n\n4. Keep your shoulders relaxed away from your ears and hold the position.",
      'high_stepping': "1. Run in place, lifting your knees as high as possible toward your chest with each step.\n\n2. Keep your hands out at waist level to touch your knees.\n\n3. Drive elbows up and down to match the leg motion, keeping the pace brisk.",
      'reverse_crunches': "1. Lie on your back with your hands by your sides, palms pressed into the floor.\n\n2. Bend your knees at a 90-degree angle and lift them toward your chest.\n\n3. Contract your abdominal muscles to elevate your hips slightly off the floor.\n\n4. Lower your hips and legs slowly, keeping control and avoiding slamming your lower back.",
      'cobra_stretch': "1. Lie face down on the mat with your legs extended straight behind you.\n\n2. Place your hands flat on the mat directly under your shoulders, elbows close to your body.\n\n3. Press down through your hands to lift your chest off the floor, arching your back.\n\n4. Keep your hips pressed to the floor, shoulders down, and look forward or slightly up.",
      'squats': "1. Keep your feet shoulder-width apart, toes pointing slightly outward.\n\n2. Lower your hips back and down, keeping chest up, until thighs are parallel to the floor.\n\n3. Press through your heels to return to a standing position.\n\n4. Keep your knees aligned over your toes and your spine neutral.",
      'push_ups': "1. Start in a high plank position, hands slightly wider than shoulders, body straight.\n\n2. Lower your chest toward the floor, keeping your elbows at a 45-degree angle.\n\n3. Keep your neck neutral and your core tight so your body does not sag.\n\n4. Push back up forcefully to return to the starting position.",
      'plank': "1. Place your forearms on the floor with elbows directly under your shoulders.\n\n2. Extend your legs straight behind you, toes tucked, lifting your body off the floor.\n\n3. Maintain a straight line from head to heels, squeezing your abs, glutes, and thighs.\n\n4. Hold this position steadily, breathing smoothly and preventing your hips from sagging.",
      'lotus_pose': "1. Sit upright on the floor with your legs crossed.\n\n2. Carefully place your right foot on top of your left thigh close to the crease of your hip.\n\n3. Similarly, lift your left foot and place it on top of your right thigh.\n\n4. Keep your hands resting on your knees, palms facing up, fingers in Gyan mudra.\n\n5. Hold the pose, breathe deeply, and keep your spine straight.",
      'easy_pose': "1. Sit comfortably with crossed legs, keeping your spine straight and shoulders relaxed.\n\n2. Place your hands on your knees with palms facing down or up.\n\n3. Close your eyes and focus on slow, deep breaths.\n\n4. Relax your facial muscles and hold the position, maintaining stability.",
      'bridge_pose': "1. Lie flat on your back on a mat, bend your knees, and place feet flat on the floor.\n\n2. Place your arms flat by your side, palms pressing down.\n\n3. Press your feet into the mat and lift your hips toward the ceiling.\n\n4. Interlace your fingers under your back to deepen the stretch if possible.\n\n5. Hold, breathing deeply, and lower down slowly.",
      'crab_pose': "1. Sit with knees bent and feet flat on the floor.\n\n2. Place hands flat behind your hips, fingers pointing forward or outward.\n\n3. Press through your hands and feet to lift your hips toward the ceiling.\n\n4. Keep your hips high and look straight up or slightly back, stretching your shoulders and chest.",
      'butterfly_pose': "1. Sit upright on the floor with the soles of your feet touching each other.\n\n2. Hold your feet or ankles firmly with both hands.\n\n3. Gently bounce your knees up and down like the wings of a butterfly.\n\n4. Maintain a straight back, breathe deeply, and feel the stretch in your inner thighs.",
      'hero_pose': "1. Kneel on the floor with your knees together and feet slightly wider than your hips.\n\n2. Lower your hips down to sit on the floor between your feet. If this is tight, sit on a block.\n\n3. Rest your hands on your thighs, palms facing down.\n\n4. Keep your chest lifted and spine tall, holding the position while breathing slowly.",
      'firelog_pose': "1. Sit on the floor with your knees bent and feet flat.\n\n2. Place your left shin parallel to the front of your mat.\n\n3. Stack your right leg on top, placing your right ankle over your left knee and right knee over left ankle.\n\n4. Fold forward slightly from your hips to deepen the stretch, keeping your spine straight.",
    };
    return details[key] ?? "Perform the exercise at a steady pace. Focus on proper form.";
  }

  @override
  void initState() {
    super.initState();
    if (widget.customExercises != null) {
      exercisesList = widget.customExercises!.map((e) {
        final key = e["key"] ?? "";
        final name = e["name"] ?? "";
        final image = e["image"] ?? "";
        final durStr = e["duration"] ?? "00:30";
        final durationSecs = _parseDurationToSeconds(durStr);
        final instruction = _getInstructionForKey(key);

        return {
          "name_key": key,
          "name": name,
          "duration": durationSecs,
          "image": image,
          "instruction": instruction,
          "icon": Icons.fitness_center,
        };
      }).toList();
    } else {
      exercisesList = exercises;
    }
    startTimer();
  }

  void startTimer() {
    timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!isPaused) {
        setState(() {
          seconds++;
          calories++;

          if (seconds >= exercisesList[currentIndex]["duration"]) {
            seconds = 0;

            if (currentIndex < exercisesList.length - 1) {
              currentIndex++;
            } else {
              timer.cancel();
              showCompleteDialog();
            }
          }
        });
      }
    });
  }

  void showCompleteDialog() {
    final languageProvider = Provider.of<LanguageProvider>(context, listen: false);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1E293B),
        title: Text(
          languageProvider.translate("workout_completed"),
          style: const TextStyle(color: Colors.white),
        ),
        content: Text(
          "${languageProvider.translate("calories_burned")}$calories kcal",
          style: const TextStyle(color: Colors.white70),
        ),
        actions: [
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: Text(languageProvider.translate("finish")),
          ),
        ],
      ),
    );
  }

  void nextExercise() {
    if (currentIndex < exercisesList.length - 1) {
      setState(() {
        currentIndex++;
        seconds = 0;
      });
    }
  }

  void previousExercise() {
    if (currentIndex > 0) {
      setState(() {
        currentIndex--;
        seconds = 0;
      });
    }
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  Widget statCard(
    IconData icon,
    String value,
    String title,
    Color color,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cardColor = isDark ? const Color(0xFF1E293B) : const Color(0xFFF1F5F9);
    final textColor = isDark ? Colors.white : Colors.black87;
    final subTextColor = isDark ? Colors.white60 : Colors.black54;

    return Container(
      width: 100,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 28),
          const SizedBox(height: 6),
          Text(
            value,
            style: TextStyle(
              color: textColor,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
          Text(
            title,
            style: TextStyle(
              color: subTextColor,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final languageProvider = Provider.of<LanguageProvider>(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final backgroundColor = isDark ? const Color(0xFF0F172A) : const Color(0xFFF8FAFC);
    final textColor = isDark ? Colors.white : Colors.black87;
    final cardColor = isDark ? const Color(0xFF1E293B) : const Color(0xFFF1F5F9);
    final subTextColor = isDark ? Colors.white60 : Colors.black54;

    double workoutProgress =
        (currentIndex + 1) / exercisesList.length;

    double exerciseProgress =
        seconds / exercisesList[currentIndex]["duration"];

    return Scaffold(
      backgroundColor: backgroundColor,

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        foregroundColor: textColor,
        title: Text(
          languageProvider.translate("workout_session"),
          style: TextStyle(fontWeight: FontWeight.bold, color: textColor),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            Row(
              mainAxisAlignment:
                  MainAxisAlignment.spaceEvenly,
              children: [
                statCard(
                  Icons.local_fire_department,
                  "$calories",
                  languageProvider.translate('calories'),
                  Colors.orange,
                ),
                statCard(
                  Icons.favorite,
                  "98",
                  languageProvider.translate('heart'),
                  Colors.red,
                ),
                statCard(
                  Icons.water_drop,
                  "$water",
                  languageProvider.translate('water'),
                  Colors.blue,
                ),
              ],
            ),

            const SizedBox(height: 20),

            LinearProgressIndicator(
              value: workoutProgress,
              minHeight: 10,
              backgroundColor: isDark ? Colors.white12 : Colors.black12,
              valueColor: AlwaysStoppedAnimation<Color>(isDark ? Colors.cyanAccent : Colors.cyan),
              borderRadius: BorderRadius.circular(20),
            ),

            const SizedBox(height: 25),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFF7C3AED),
                    Color(0xFF2563EB),
                  ],
                ),
                borderRadius:
                    BorderRadius.circular(30),
              ),
              child: Column(
                children: [
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      SizedBox(
                        width: 130,
                        height: 130,
                        child: CircularProgressIndicator(
                          value: exerciseProgress,
                          strokeWidth: 10,
                          color: Colors.white,
                          backgroundColor:
                              Colors.white24,
                        ),
                      ),
                      exercisesList[currentIndex]["image"] != null && exercisesList[currentIndex]["image"] != ""
                          ? ClipOval(
                              child: Image.asset(
                                exercisesList[currentIndex]["image"],
                                width: 100,
                                height: 100,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) => const Icon(
                                  Icons.fitness_center,
                                  color: Colors.white,
                                  size: 60,
                                ),
                              ),
                            )
                          : Icon(
                              exercisesList[currentIndex]["icon"] ?? Icons.fitness_center,
                              color: Colors.white,
                              size: 60,
                            ),
                    ],
                  ),

                  const SizedBox(height: 15),

                  Text(
                    exercisesList[currentIndex]["name"] ?? languageProvider.translate(exercisesList[currentIndex]["name_key"]),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    "$seconds / ${exercisesList[currentIndex]["duration"]} ${languageProvider.translate('seconds')}",
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 18,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            Card(
              color: cardColor,
              shape: RoundedRectangleBorder(
                borderRadius:
                    BorderRadius.circular(20),
              ),
              child: Padding(
                padding: const EdgeInsets.all(15),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.info,
                          color: textColor,
                        ),
                        const SizedBox(width: 10),
                        Text(
                          languageProvider.translate('instructions'),
                          style: TextStyle(
                            color: textColor,
                            fontWeight:
                                FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      exercisesList[currentIndex]["instruction"] ?? languageProvider.translate(exercisesList[currentIndex]["instruction_key"]),
                      style: TextStyle(
                        color: subTextColor,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: cardColor,
                borderRadius:
                    BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  const Icon(
                    Icons.emoji_events,
                    color: Colors.amber,
                    size: 40,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    languageProvider.translate('motivation_quote'),
                    style: TextStyle(
                      color: textColor,
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            ListView.builder(
              shrinkWrap: true,
              physics:
                  const NeverScrollableScrollPhysics(),
              itemCount: exercisesList.length,
              itemBuilder: (context, index) {
                bool active =
                    index == currentIndex;

                return Card(
                  color: active
                      ? (isDark ? Colors.deepPurple : Colors.deepPurple.shade100)
                      : cardColor,
                  child: ListTile(
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: exercisesList[index]["image"] != null && exercisesList[index]["image"] != ""
                          ? Image.asset(
                              exercisesList[index]["image"],
                              width: 40,
                              height: 40,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) => Icon(Icons.fitness_center, color: active ? Colors.white : textColor),
                            )
                          : Icon(
                              exercisesList[index]["icon"] ?? Icons.fitness_center,
                              color: active ? Colors.white : textColor,
                            ),
                    ),
                    title: Text(
                      exercisesList[index]["name"] ?? languageProvider.translate(exercisesList[index]["name_key"]),
                      style: TextStyle(
                        color: active ? (isDark ? Colors.white : Colors.black87) : textColor,
                        fontWeight: active ? FontWeight.bold : FontWeight.normal,
                      ),
                    ),
                    subtitle: Text(
                      "${exercisesList[index]["duration"]} ${languageProvider.translate('seconds')}",
                      style: TextStyle(
                        color: active ? (isDark ? Colors.white70 : Colors.black54) : subTextColor,
                      ),
                    ),
                  ),
                );
              },
            ),

            const SizedBox(height: 20),

            Row(
              mainAxisAlignment:
                  MainAxisAlignment.spaceEvenly,
              children: [
                IconButton(
                  onPressed: previousExercise,
                  icon: Icon(
                    Icons.skip_previous,
                    size: 40,
                    color: textColor,
                  ),
                ),
                IconButton(
                  onPressed: () {
                    setState(() {
                      isPaused = !isPaused;
                    });
                  },
                  icon: Icon(
                    isPaused
                        ? Icons.play_circle_fill
                        : Icons.pause_circle_filled,
                    color: Colors.orange,
                    size: 60,
                  ),
                ),
                IconButton(
                  onPressed: nextExercise,
                  icon: Icon(
                    Icons.skip_next,
                    size: 40,
                    color: textColor,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            ElevatedButton.icon(
              onPressed: () {
                setState(() {
                  water++;
                });
              },
              icon: const Icon(Icons.water_drop),
              label: Text(languageProvider.translate('drink_water')),
              style: ElevatedButton.styleFrom(
                backgroundColor: isDark ? Colors.blue.shade900 : Colors.blue.shade100,
                foregroundColor: isDark ? Colors.white : Colors.blue.shade900,
                minimumSize:
                    const Size(double.infinity, 55),
              ),
            ),

            const SizedBox(height: 10),

            ElevatedButton.icon(
              onPressed: () {
                timer?.cancel();
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
                minimumSize:
                    const Size(double.infinity, 55),
              ),
              icon: const Icon(Icons.stop),
              label: Text(languageProvider.translate('stop_workout')),
            ),
          ],
        ),
      ),
    );
  }
}