import 'package:flutter/material.dart';

class StreakPage extends StatelessWidget {
  const StreakPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final backgroundColor = isDark ? const Color(0xFF0F172A) : const Color(0xFFF8FAFC);
    final textColor = isDark ? Colors.white : Colors.black87;

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: textColor),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Spacer(flex: 1),

              // Streak Flame Widget
              SizedBox(
                width: 180,
                height: 180,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // Flame body
                    const Icon(
                      Icons.local_fire_department,
                      size: 170,
                      color: Color(0xFFFF5252),
                    ),// White center circle inside the flame
Positioned(
  bottom: 38,
  child: Container(
    width: 58,
    height: 58,
    decoration: const BoxDecoration(
      color: Colors.white,
      shape: BoxShape.circle,
    ),
    alignment: Alignment.center,
    child: const Text(
      "0",
      style: TextStyle(
        color: Color.fromARGB(255, 241, 238, 238),
        fontSize: 28,
        fontWeight: FontWeight.bold,
      ),
    ),
  ),
),
                    
                    // White center circle inside the flame
                   
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Day Streak Header
              Text(
                "Day Streak",
                style: TextStyle(
                  color: textColor,
                  fontSize: 32,
                  fontWeight: FontWeight.w900,
                ),
              ),

              const SizedBox(height: 8),

              // Best Streak Wreath Label
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.star_half_rounded, color: Colors.blue.withOpacity(0.4), size: 24),
                  const SizedBox(width: 6),
                  const Text(
                    "Best: 1 day",
                    style: TextStyle(
                      color: Color(0xFF0052FF),
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Icon(Icons.star_half_rounded, color: Colors.blue.withOpacity(0.4), size: 24),
                ],
              ),

              const Spacer(flex: 1),

              // Calendar Card Tracker
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                decoration: BoxDecoration(
                  color: isDark ? const Color(0xFF1E293B) : Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(
                    color: isDark ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.04),
                  ),
                  boxShadow: isDark ? [] : [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.02),
                      blurRadius: 12,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    // Weekday headers
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: const [
                        Text("S", style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
                        Text("M", style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
                        Text("T", style: TextStyle(color: Color(0xFF0052FF), fontWeight: FontWeight.bold)),
                        Text("W", style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
                        Text("T", style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
                        Text("F", style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
                        Text("S", style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
                      ],
                    ),
                    const SizedBox(height: 16),
                    // Date days row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildDayCircle("28", false, isDark),
                        _buildDayCircle("29", false, isDark),
                        _buildDayCircle("30", true, isDark), // Active Tuesday 30
                        _buildDayCircle("1", false, isDark),
                        _buildDayCircle("2", false, isDark),
                        _buildDayCircle("3", false, isDark),
                        _buildDayCircle("4", false, isDark),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Motivation caption
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  "Jump back in today! You have the power to exceed your limits.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: isDark ? Colors.white60 : Colors.black54,
                    fontSize: 15,
                    height: 1.4,
                  ),
                ),
              ),

              const Spacer(flex: 2),

              // Action buttons
              SizedBox(
                width: double.infinity,
                height: 56,
                child: OutlinedButton(
                  onPressed: () => Navigator.pop(context),
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Color(0xFF0052FF), width: 2),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(28),
                    ),
                  ),
                  child: const Text(
                    "Start Workout",
                    style: TextStyle(
                      color: Color(0xFF0052FF),
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 14),

              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: () {
                    // Check Reward popup placeholder
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Reward check successful! Great job on your streak."),
                        backgroundColor: Color(0xFF0052FF),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF0052FF),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(28),
                    ),
                    elevation: 0,
                  ),
                  child: const Text(
                    "Check Reward",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDayCircle(String day, bool isActive, bool isDark) {
    return Container(
      width: 38,
      height: 38,
      decoration: BoxDecoration(
        color: isActive
            ? const Color(0xFF0052FF)
            : (isDark ? Colors.white.withOpacity(0.06) : const Color(0xFFF1F3F5)),
        shape: BoxShape.circle,
      ),
      alignment: Alignment.center,
      child: Text(
        day,
        style: TextStyle(
          color: isActive
              ? Colors.white
              : (isDark ? Colors.white70 : Colors.black87),
          fontWeight: FontWeight.bold,
          fontSize: 15,
        ),
      ),
    );
  }
}
