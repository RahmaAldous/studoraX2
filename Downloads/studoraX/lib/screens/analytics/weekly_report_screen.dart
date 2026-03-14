import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:provider/provider.dart';
import '../../providers/study_provider.dart';
import '../../theme/app_theme.dart';
import '../../widgets/custom_widgets.dart';

class WeeklyReportScreen extends StatelessWidget {
  const WeeklyReportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final studyProvider = Provider.of<StudyProvider>(context);
    final aiTasks = studyProvider.tasks.where((t) => t.isAiGenerated).toList();
    final int completedCount = aiTasks.where((t) => t.isCompleted).length;
    final int totalCount = aiTasks.length;
    final double completionRate = totalCount > 0 ? completedCount / totalCount : 0.0;
    final int percent = (completionRate * 100).toInt();
    final bool isLow = percent < 50;

    return FoggyBackground(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FadeInDown(
              child: const Text('Weekly Report', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white)),
            ),
            const SizedBox(height: 32),
            FadeInUp(
              child: Container(
                padding: const EdgeInsets.all(24),
                decoration: AppTheme.glassCardDecoration,
                child: Column(
                  children: [
                    const Text('Task Completion Feedback', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)),
                    const SizedBox(height: 24),
                    CircularPercentIndicator(
                      radius: 80.0,
                      lineWidth: 15.0,
                      percent: completionRate,
                      circularStrokeCap: CircularStrokeCap.round,
                      center: Text('$percent%', style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white)),
                      progressColor: isLow ? AppTheme.statusOrange : AppTheme.softMint,
                      backgroundColor: Colors.white.withOpacity(0.1),
                    ),
                    const SizedBox(height: 24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _buildStatText('Total Tasks', '$totalCount'),
                        _buildStatText('Completed', '$completedCount', AppTheme.softMint),
                      ],
                    ),
                    const SizedBox(height: 24),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: (isLow ? AppTheme.statusOrange : AppTheme.softMint).withOpacity(0.1), 
                        borderRadius: BorderRadius.circular(12), 
                        border: Border.all(color: (isLow ? AppTheme.statusOrange : AppTheme.softMint).withOpacity(0.3))
                      ),
                      child: Text(
                        isLow 
                          ? 'Low Completion: You completed only $percent% of the AI recommendations this week. Try improving your study consistency.'
                          : 'Great Completion: You completed $percent% of your tasks! You are on the right track for academic excellence.', 
                        style: TextStyle(color: isLow ? AppTheme.statusOrange : AppTheme.softMint, fontSize: 14)
                      ),
                    )
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            FadeInUp(
              delay: const Duration(milliseconds: 200),
              child: Container(
                padding: const EdgeInsets.all(24),
                decoration: AppTheme.glassCardDecoration,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Weekly Transitions', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)),
                    const SizedBox(height: 24),
                    _buildTrendRow('Academic Stability', '+5%', AppTheme.softMint, Icons.trending_up),
                    const Divider(color: Colors.white10),
                    _buildTrendRow('Mental Health', '-2%', AppTheme.statusRed, Icons.trending_down),
                    const Divider(color: Colors.white10),
                    _buildTrendRow('Passion Index', '+1%', AppTheme.softMint, Icons.trending_up),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatText(String label, String value, [Color valueColor = Colors.white]) {
    return Column(
      children: [
        Text(value, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: valueColor)),
        const SizedBox(height: 4),
        Text(label, style: TextStyle(fontSize: 14, color: Colors.white.withOpacity(0.6))),
      ],
    );
  }

  Widget _buildTrendRow(String title, String trend, Color trendColor, IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: const TextStyle(color: Colors.white, fontSize: 16)),
          Row(
            children: [
              Text(trend, style: TextStyle(color: trendColor, fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(width: 8),
              Icon(icon, color: trendColor, size: 20),
            ],
          )
        ],
      ),
    );
  }
}
