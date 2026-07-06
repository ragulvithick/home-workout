import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:provider/provider.dart';
import 'package:home_app/language_provider.dart';

class ReportPage extends StatelessWidget {
  const ReportPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? Colors.white : Colors.black87;
    final rodColor = isDark ? Colors.cyanAccent : Colors.cyan;
    final languageProvider = Provider.of<LanguageProvider>(context);

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,

      appBar: AppBar(
        title: Text(languageProvider.translate('report')),
        centerTitle: true,
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        foregroundColor: textColor,
        elevation: 0,
        iconTheme: IconThemeData(color: textColor),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Text(
              languageProvider.translate('weekly_progress'),
              style: TextStyle(
                color: textColor,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            Container(
              height: 250,
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                borderRadius: BorderRadius.circular(20),
              ),
              child: BarChart(
                BarChartData(
                  borderData: FlBorderData(show: false),

                  gridData: FlGridData(show: false),

                  titlesData: FlTitlesData(
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, meta) {
                          return Text(
                            value.toInt().toString(),
                            style: TextStyle(
                              color: isDark ? Colors.white54 : Colors.black54,
                              fontSize: 12,
                            ),
                          );
                        },
                      ),
                    ),

                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget:
                            (value, meta) {
                          const days = [
                            "M",
                            "T",
                            "W",
                            "T",
                            "F",
                            "S",
                            "S"
                          ];

                          return Text(
                            days[value.toInt()],
                            style: TextStyle(
                              color: isDark ? Colors.white : Colors.black87,
                            ),
                          );
                        },
                      ),
                    ),
                  ),

                  barGroups: [
                    _bar(0, 4, rodColor),
                    _bar(1, 6, rodColor),
                    _bar(2, 5, rodColor),
                    _bar(3, 8, rodColor),
                    _bar(4, 7, rodColor),
                    _bar(5, 10, rodColor),
                    _bar(6, 8, rodColor),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 25),

            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics:
                  const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,

              children: [

                StatCard(
                  title: languageProvider.translate('calories'),
                  value: "2450",
                  icon: Icons.local_fire_department,
                  color: Colors.orange,
                ),

                StatCard(
                  title: languageProvider.translate('workouts'),
                  value: "18",
                  icon: Icons.fitness_center,
                  color: Colors.cyan,
                ),

                StatCard(
                  title: languageProvider.translate('water'),
                  value: "3.2L",
                  icon: Icons.water_drop,
                  color: Colors.blue,
                ),

                StatCard(
                  title: languageProvider.translate('bmi'),
                  value: "22.4",
                  icon: Icons.monitor_weight,
                  color: Colors.green,
                ),
              ],
            ),

            const SizedBox(height: 25),

            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                borderRadius: BorderRadius.circular(20),
              ),

              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [

                  Text(
                    languageProvider.translate('achievements'),
                    style: TextStyle(
                      color: textColor,
                      fontSize: 22,
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 15),

                  ListTile(
                    leading: const Icon(
                      Icons.emoji_events,
                      color: Colors.amber,
                    ),
                    title: Text(
                      languageProvider.translate('streak_achievement'),
                      style: TextStyle(
                        color: textColor,
                      ),
                    ),
                  ),

                  ListTile(
                    leading: const Icon(
                      Icons.local_fire_department,
                      color: Colors.orange,
                    ),
                    title: Text(
                      languageProvider.translate('calories_achievement'),
                      style: TextStyle(
                        color: textColor,
                      ),
                    ),
                  ),

                  ListTile(
                    leading: const Icon(
                      Icons.star,
                      color: Colors.cyan,
                    ),
                    title: Text(
                      languageProvider.translate('level_achievement'),
                      style: TextStyle(
                        color: textColor,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  static BarChartGroupData _bar(
      int x,
      double y,
      Color rodColor,
      ) {
    return BarChartGroupData(
      x: x,
      barRods: [
        BarChartRodData(
          toY: y,
          color: rodColor,
          width: 18,
          borderRadius:
              BorderRadius.circular(10),
        ),
      ],
    );
  }
}

class StatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const StatCard({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? Colors.white : Colors.black87;

    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius:
            BorderRadius.circular(20),
      ),

      child: Column(
        mainAxisAlignment:
            MainAxisAlignment.center,
        children: [
          Icon(icon,
              color: color,
              size: 35),

          const SizedBox(height: 10),

          Text(
            value,
            style: TextStyle(
              color: textColor,
              fontSize: 24,
              fontWeight:
                  FontWeight.bold,
            ),
          ),

          Text(
            title,
            style: const TextStyle(
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}