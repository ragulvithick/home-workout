import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:home_app/language_provider.dart';
import 'package:home_app/workoutScreen/workout_start_page.dart';

class BodyFocusWorkoutPage extends StatefulWidget {
  final String focusName;

  const BodyFocusWorkoutPage({super.key, required this.focusName});

  @override
  State<BodyFocusWorkoutPage> createState() => _BodyFocusWorkoutPageState();
}

class _BodyFocusWorkoutPageState extends State<BodyFocusWorkoutPage> {
  late List<Map<String, String>> _exercises;

  @override
  void initState() {
    super.initState();
    _loadDefaultExercises();
  }

  void _loadDefaultExercises() {
    if (widget.focusName == "Chest") {
      _exercises = [
        {
          "key": "push_up",
          "name": "Push Up",
          "duration": "00:30",
          "image": "assets/images/pushup.png"
        },
        {
          "key": "knee_push_ups",
          "name": "Knee Push Ups",
          "duration": "00:30",
          "image": "assets/images/knee_pushups.png"
        },
        {
          "key": "box_push_ups",
          "name": "Box Push Ups",
          "duration": "00:30",
          "image": "assets/images/box_pushups.png"
        },
        {
          "key": "chest_press_pulse",
          "name": "Chest Press Pulse",
          "duration": "00:30",
          "image": "assets/images/chest_press_pulse.png"
        }
      ];
    } else if (widget.focusName == "Arm & Shoulder") {
      _exercises = [
        {
          "key": "punches",
          "name": "Punches",
          "duration": "00:30",
          "image": "assets/images/punches.png"
        },
        {
          "key": "jumping_jacks",
          "name": "Jumping Jacks",
          "duration": "00:30",
          "image": "assets/images/jumping_jacks.png"
        },
        {
          "key": "push_up",
          "name": "Arm Push Up",
          "duration": "00:30",
          "image": "assets/images/pushup.png"
        }
      ];
    } else if (widget.focusName == "Butt & Leg") {
      _exercises = [
        {
          "key": "squats",
          "name": "Squats",
          "duration": "00:30",
          "image": "assets/images/squats.png"
        },
        {
          "key": "bridge",
          "name": "Bridge Pose",
          "duration": "00:30",
          "image": "assets/images/bridge.png"
        },
        {
          "key": "high_stepping",
          "name": "High Stepping",
          "duration": "00:30",
          "image": "assets/images/high_stepping.png"
        },
        {
          "key": "side_lying_floor_stretch_left",
          "name": "Leg Floor Stretch",
          "duration": "00:30",
          "image": "assets/images/side_lying_floor_stretch_left.png"
        }
      ];
    } else {
      // Six pack
      _exercises = [
        {
          "key": "plank",
          "name": "Plank Hold",
          "duration": "00:30",
          "image": "assets/images/plank.png"
        },
        {
          "key": "reverse_crunches",
          "name": "Reverse Crunches",
          "duration": "00:30",
          "image": "assets/images/reverse_crunches.png"
        },
        {
          "key": "mountain_climber",
          "name": "Mountain Climbers",
          "duration": "00:30",
          "image": "assets/images/mountain_climber.png"
        },
        {
          "key": "cobra_stretch",
          "name": "Cobra Stretch",
          "duration": "00:30",
          "image": "assets/images/cobra_stretch.png"
        }
      ];
    }
  }

  void _showAddWorkoutDialog() {
    final nameController = TextEditingController();
    final durationController = TextEditingController(text: "30");

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: const Color(0xFF1E293B),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: const Text(
            "Add Custom Workout",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  labelText: "Workout Name",
                  labelStyle: const TextStyle(color: Colors.white70),
                  enabledBorder: OutlineInputBorder(
                    borderSide: const BorderSide(color: Colors.white30),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: const BorderSide(color: Color(0xFF6366F1)),
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: durationController,
                keyboardType: TextInputType.number,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  labelText: "Duration (seconds)",
                  labelStyle: const TextStyle(color: Colors.white70),
                  enabledBorder: OutlineInputBorder(
                    borderSide: const BorderSide(color: Colors.white30),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: const BorderSide(color: Color(0xFF6366F1)),
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel", style: TextStyle(color: Colors.white60)),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF6366F1),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onPressed: () {
                final name = nameController.text.trim();
                final secs = int.tryParse(durationController.text) ?? 30;
                if (name.isNotEmpty) {
                  setState(() {
                    final timestamp = DateTime.now().millisecondsSinceEpoch;
                    _exercises.add({
                      "key": "${name.toLowerCase().replaceAll(' ', '_')}_$timestamp",
                      "name": name,
                      "duration": "00:${secs.toString().padLeft(2, '0')}",
                      "image": ""
                    });
                  });
                  Navigator.pop(context);
                }
              },
              child: const Text("Add"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final languageProvider = Provider.of<LanguageProvider>(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final backgroundColor = isDark ? const Color(0xFF0F172A) : Colors.white;
    final textColor = isDark ? Colors.white : Colors.black87;
    final cardColor = isDark ? const Color(0xFF1E293B) : const Color(0xFFF1F5F9);

    // Get color theme based on focus
    Color focusColor;
    if (widget.focusName == "Chest") {
      focusColor = const Color(0xFF3498DB);
    } else if (widget.focusName == "Arm & Shoulder") {
      focusColor = const Color(0xFF6366F1);
    } else if (widget.focusName == "Butt & Leg") {
      focusColor = const Color(0xFFDECBA4);
    } else {
      focusColor = const Color(0xFF928DAB);
    }

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: textColor),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          widget.focusName,
          style: TextStyle(
            color: textColor,
            fontWeight: FontWeight.w900,
            fontSize: 24,
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.add, color: textColor),
            onPressed: _showAddWorkoutDialog,
          ),
        ],
      ),
      body: Column(
        children: [
          // Banner Info
          Container(
            width: double.infinity,
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [focusColor.withOpacity(0.8), focusColor],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: focusColor.withOpacity(0.3),
                  blurRadius: 12,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "${widget.focusName} Focus Plan",
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  "Get ready to tone and build strength in your ${widget.focusName.toLowerCase()}. Customize your routine below and start training.",
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    const Icon(Icons.timer, color: Colors.white70, size: 16),
                    const SizedBox(width: 4),
                    Text(
                      "${_exercises.length * 30}s Total Duration",
                      style: const TextStyle(color: Colors.white70, fontSize: 13),
                    ),
                    const SizedBox(width: 16),
                    const Icon(Icons.fitness_center, color: Colors.white70, size: 16),
                    const SizedBox(width: 4),
                    Text(
                      "${_exercises.length} Workouts",
                      style: const TextStyle(color: Colors.white70, fontSize: 13),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Exercises List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _exercises.length,
              itemBuilder: (context, index) {
                final ex = _exercises[index];
                return Dismissible(
                  key: Key(ex['key'] ?? ex['name'] ?? index.toString()),
                  direction: DismissDirection.endToStart,
                  background: Container(
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 20),
                    decoration: BoxDecoration(
                      color: Colors.redAccent,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Icon(Icons.delete, color: Colors.white),
                  ),
                  onDismissed: (direction) {
                    setState(() {
                      _exercises.removeAt(index);
                    });
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text("Removed ${ex['name']}"),
                        action: SnackBarAction(
                          label: "Undo",
                          onPressed: () {
                            setState(() {
                              _exercises.insert(index, ex);
                            });
                          },
                        ),
                      ),
                    );
                  },
                  child: Card(
                    color: cardColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    margin: const EdgeInsets.only(bottom: 12),
                    child: ListTile(
                      contentPadding: const EdgeInsets.all(12),
                      leading: Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          color: backgroundColor,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: ex['image'] != null && ex['image'] != ""
                            ? ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: Image.asset(
                                  ex['image']!,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) =>
                                      Icon(Icons.fitness_center, color: focusColor),
                                ),
                              )
                            : Icon(Icons.fitness_center, color: focusColor),
                      ),
                      title: Text(
                        ex['name']!,
                        style: TextStyle(
                          color: textColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      subtitle: Text(
                        "${ex['duration']} ${languageProvider.translate('seconds')}",
                        style: const TextStyle(color: Colors.grey, fontSize: 13),
                      ),
                      trailing: IconButton(
                        icon: const Icon(Icons.remove_circle_outline, color: Colors.redAccent),
                        onPressed: () {
                          setState(() {
                            _exercises.removeAt(index);
                          });
                        },
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          // Bottom Start Button
          Padding(
            padding: const EdgeInsets.all(16),
            child: SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: _exercises.isEmpty
                    ? null
                    : () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => WorkoutStartPage(
                              customExercises: _exercises,
                            ),
                          ),
                        );
                      },
                style: ElevatedButton.styleFrom(
                  backgroundColor: focusColor,
                  disabledBackgroundColor: Colors.grey.shade700,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(28),
                  ),
                  elevation: 0,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Text(
                      "START WORKOUT",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.0,
                      ),
                    ),
                    SizedBox(width: 8),
                    Icon(Icons.play_arrow, color: Colors.white),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
