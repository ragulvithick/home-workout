
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:home_app/language_provider.dart';

class WaterTrackerApp extends StatelessWidget {
  const WaterTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const WaterTrackerPage();
  }
}

class WaterTrackerPage extends StatefulWidget {
  const WaterTrackerPage({super.key});

  @override
  State<WaterTrackerPage> createState() => _WaterTrackerPageState();
}

class _WaterTrackerPageState extends State<WaterTrackerPage> {
  double currentWater = 2.25;
  final double goalWater = 3.0;

  @override
  Widget build(BuildContext context) {
    double progress = currentWater / goalWater;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? Colors.white : Colors.black87;
    final languageProvider = Provider.of<LanguageProvider>(context);

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        elevation: 0,
        title: Text(
          languageProvider.translate('water_tracker'),
          style: TextStyle(
            color: textColor,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        iconTheme: IconThemeData(color: textColor),
      ),
      body: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                borderRadius: BorderRadius.circular(30),
                boxShadow: [
                  BoxShadow(
                    color: isDark
                        ? Colors.cyanAccent.withOpacity(0.15)
                        : Colors.cyan.withOpacity(0.08),
                    blurRadius: 25,
                    spreadRadius: 3,
                  ),
                ],
              ),
              child: Column(
                children: [
                  Text(
                    languageProvider.translate('today_hydration'),
                    style: TextStyle(
                      color: isDark ? Colors.white70 : Colors.black54,
                      fontSize: 18,
                    ),
                  ),

                  const SizedBox(height: 25),

                  Stack(
                    alignment: Alignment.center,
                    children: [
                      SizedBox(
                        height: 220,
                        width: 220,
                        child: CircularProgressIndicator(
                          value: progress,
                          strokeWidth: 15,
                          backgroundColor: isDark ? Colors.white10 : Colors.black12,
                          color: isDark ? Colors.cyanAccent : Colors.cyan,
                        ),
                      ),
                      Column(
                        children: [
                          Icon(
                            Icons.water_drop,
                            color: isDark ? Colors.cyanAccent : Colors.cyan,
                            size: 55,
                          ),
                          const SizedBox(height: 10),
                          Text(
                            "${currentWater.toStringAsFixed(2)} L",
                            style: TextStyle(
                              color: textColor,
                              fontSize: 34,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            "${languageProvider.translate('goal')} ${goalWater.toStringAsFixed(1)} L",
                            style: TextStyle(
                              color: isDark ? Colors.white54 : Colors.black54,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                  const SizedBox(height: 25),

                  Text(
                    "${(progress * 100).toInt()}% ${languageProvider.translate('completed')}",
                    style: TextStyle(
                      color: isDark ? Colors.cyanAccent : Colors.cyan,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                buildStatCard(
                  context,
                  icon: Icons.local_drink,
                  title: languageProvider.translate('glasses'),
                  value: "${(currentWater * 4).toInt()}",
                ),
                buildStatCard(
                  context,
                  icon: Icons.flag,
                  title: languageProvider.translate('goal'),
                  value: "3L",
                ),
                buildStatCard(
                  context,
                  icon: Icons.water,
                  title: languageProvider.translate('left'),
                  value:
                      "${(goalWater - currentWater).toStringAsFixed(2)}L",
                ),
              ],
            ),

            const SizedBox(height: 25),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    languageProvider.translate('hydration_tips'),
                    style: TextStyle(
                      color: textColor,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    "• ${languageProvider.translate('tip_1')}",
                    style: TextStyle(color: isDark ? Colors.white70 : Colors.black87),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "• ${languageProvider.translate('tip_2')}",
                    style: TextStyle(color: isDark ? Colors.white70 : Colors.black87),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "• ${languageProvider.translate('tip_3')}",
                    style: TextStyle(color: isDark ? Colors.white70 : Colors.black87),
                  ),
                ],
              ),
            ),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              height: 60,
              child: ElevatedButton.icon(
                onPressed: () {
                  setState(() {
                    if (currentWater < goalWater) {
                      currentWater += 0.25;
                    }
                  });
                },
                icon: const Icon(Icons.add),
                label: Text(
                  languageProvider.translate('add_250_ml'),
                  style: const TextStyle(
                    fontSize: 18,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: isDark ? Colors.cyanAccent : Colors.cyan,
                  foregroundColor: isDark ? Colors.black : Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildStatCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String value,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? Colors.white : Colors.black87;

    return Container(
      width: 105,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: isDark ? Colors.white10 : Colors.black12,
        ),
      ),
      child: Column(
        children: [
          Icon(
            icon,
            color: isDark ? Colors.cyanAccent : Colors.cyan,
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              color: textColor,
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
          Text(
            title,
            style: TextStyle(
              color: isDark ? Colors.white54 : Colors.black54,
            ),
          ),
        ],
      ),
    );
  }
}
