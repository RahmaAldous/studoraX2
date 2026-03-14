import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';
import '../../providers/study_provider.dart';
import '../../theme/app_theme.dart';
import '../../widgets/custom_widgets.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final studyProvider = Provider.of<StudyProvider>(context);
    final tasks = studyProvider.tasks;
    final int completedCount = tasks.where((t) => t.isCompleted).length;
    final int totalCount = tasks.length;
    final double taskCompletionPercent = studyProvider.completionRate * 100;

    return FoggyBackground(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top Header Info
            FadeInDown(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Dashboard',
                    style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Colors.white),
                  ),
                  CircleAvatar(
                    backgroundColor: AppTheme.softMint.withOpacity(0.2),
                    child: const Icon(Icons.notifications_outlined,
                        color: AppTheme.softMint),
                  )
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Section 1: Student Status Card
            FadeInUp(
              child: _buildStudentStatusCard(taskCompletionPercent),
            ),
            const SizedBox(height: 24),

            // Section 2: Active Subject Tracking
            FadeInUp(
              delay: const Duration(milliseconds: 100),
              child: _buildSubjectsBeingStudied(studyProvider.subjects),
            ),
            const SizedBox(height: 24),

            // Responsive Layout for Weekly Tasks and Progress Integrations
            LayoutBuilder(
              builder: (context, constraints) {
                if (constraints.maxWidth > 800) {
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                          flex: 2,
                          child: _buildWeeklyTasks(
                              context, tasks, completedCount, totalCount)),
                      const SizedBox(width: 24),
                      Expanded(
                          flex: 1,
                          child: _buildCircularProgressSystem(
                              taskCompletionPercent)),
                    ],
                  );
                } else {
                  return Column(
                    children: [
                      _buildWeeklyTasks(
                          context, tasks, completedCount, totalCount),
                      const SizedBox(height: 24),
                      _buildCircularProgressSystem(taskCompletionPercent),
                    ],
                  );
                }
              },
            ),
            const SizedBox(height: 24),

            // Section: Material Usage
            FadeInUp(
              delay: const Duration(milliseconds: 400),
              child: _buildMaterialUsageChart(studyProvider.materials),
            ),
            const SizedBox(height: 24),

            // Section: Dynamic Performance Charts
            FadeInUp(
              delay: const Duration(milliseconds: 500),
              child: _buildPerformanceCharts(),
            ),
            const SizedBox(height: 24),

            // Section: Weekly Evaluation & Recommendation
            FadeInUp(
              delay: const Duration(milliseconds: 600),
              child: _buildWeeklyEvaluationPanel(taskCompletionPercent),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildStudentStatusCard(double taskCompletionPercent) {
    final bool isLow = taskCompletionPercent < 50;
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: AppTheme.glassCardDecoration,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('AI Student Classification',
                    style: TextStyle(
                        fontSize: 14, color: Colors.white.withOpacity(0.7))),
                const SizedBox(height: 8),
                Text(
                    isLow
                        ? 'Partially Following AI'
                        : 'Excellently Following AI',
                    style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white)),
                const SizedBox(height: 12),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: (isLow ? AppTheme.statusOrange : AppTheme.softMint)
                        .withOpacity(0.2),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                        color:
                            (isLow ? AppTheme.statusOrange : AppTheme.softMint)
                                .withOpacity(0.5)),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                          isLow
                              ? Icons.warning_amber_rounded
                              : Icons.check_circle_outline,
                          size: 16,
                          color: isLow
                              ? AppTheme.statusOrange
                              : AppTheme.softMint),
                      const SizedBox(width: 8),
                      Text(isLow ? 'Action Required' : 'On Track',
                          style: TextStyle(
                              color: isLow
                                  ? AppTheme.statusOrange
                                  : AppTheme.softMint,
                              fontWeight: FontWeight.bold,
                              fontSize: 12)),
                    ],
                  ),
                )
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: (isLow ? AppTheme.statusOrange : AppTheme.softMint)
                  .withOpacity(0.1),
              border: Border.all(
                  color: (isLow ? AppTheme.statusOrange : AppTheme.softMint)
                      .withOpacity(0.3),
                  width: 2),
            ),
            child: FaIcon(FontAwesomeIcons.robot,
                size: 40,
                color: isLow ? AppTheme.statusOrange : AppTheme.softMint),
          )
        ],
      ),
    );
  }

  Widget _buildSubjectsBeingStudied(List<StudySubject> subjects) {
    return Container(
      padding: const EdgeInsets.all(24),
      width: double.infinity,
      decoration: AppTheme.glassCardDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Subjects Active This Week',
              style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white)),
          const SizedBox(height: 16),
          Wrap(
            spacing: 12.0,
            runSpacing: 12.0,
            children: subjects
                .map((sub) => _buildSubjectChip(sub.name, sub.color))
                .toList(),
          )
        ],
      ),
    );
  }

  Widget _buildSubjectChip(String text, Color color) {
    return Chip(
      label: Text(text,
          style: TextStyle(color: color, fontWeight: FontWeight.bold)),
      backgroundColor: color.withOpacity(0.1),
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: color.withOpacity(0.5))),
    );
  }

  Widget _buildCircularProgressSystem(double taskCompletion) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: AppTheme.glassCardDecoration,
      child: Column(
        children: [
          const Align(
            alignment: Alignment.centerLeft,
            child: Text('Performance Goals',
                style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white)),
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildProgressIndicator(
                  taskCompletion, 'Task Completion', AppTheme.softMint),
              _buildProgressIndicator(
                  40, 'AI Suggestions', AppTheme.statusOrange),
            ],
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildProgressIndicator(80, 'Weekly Study', Colors.blueAccent),
              _buildProgressIndicator(
                  90, 'Material Ready', Colors.purpleAccent),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildProgressIndicator(double percent, String label, Color color) {
    return Column(
      children: [
        CircularPercentIndicator(
          radius: 40.0,
          lineWidth: 8.0,
          percent: percent / 100,
          center: Text('${percent.toInt()}%',
              style: const TextStyle(
                  fontWeight: FontWeight.bold, color: Colors.white)),
          progressColor: color,
          backgroundColor: Colors.white.withOpacity(0.1),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(color: Colors.white.withOpacity(0.7), fontSize: 12),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildWeeklyTasks(
      BuildContext context, List<StudyTask> tasks, int completed, int total) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: AppTheme.glassCardDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('AI Weekly To-Do List',
                  style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white)),
              Text('$completed/$total Tasks',
                  style: const TextStyle(
                      color: AppTheme.softMint, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 24),
          ...tasks.map((task) => _buildTaskTile(context, task)),
        ],
      ),
    );
  }

  Widget _buildTaskTile(BuildContext context, StudyTask task) {
    final isCompleted = task.isCompleted;
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(vertical: 4),
      decoration: BoxDecoration(
        color: isCompleted
            ? Colors.white.withOpacity(0.02)
            : Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
            color: isCompleted
                ? Colors.transparent
                : Colors.white.withOpacity(0.1)),
      ),
      child: ListTile(
        onTap: () {
          Provider.of<StudyProvider>(context, listen: false)
              .toggleTask(task.id);
        },
        leading: Icon(
          isCompleted
              ? Icons.check_circle_rounded
              : Icons.radio_button_off_rounded,
          color:
              isCompleted ? AppTheme.softMint : Colors.white.withOpacity(0.3),
        ),
        title: Text(
          task.description,
          style: TextStyle(
            color: isCompleted ? Colors.white.withOpacity(0.3) : Colors.white,
            fontWeight: isCompleted ? FontWeight.normal : FontWeight.bold,
            decoration:
                isCompleted ? TextDecoration.lineThrough : TextDecoration.none,
          ),
        ),
        trailing: !isCompleted
            ? const Icon(Icons.chevron_right, color: Colors.white24, size: 16)
            : null,
      ),
    );
  }

  Widget _buildMaterialUsageChart(List<StudyMaterial> materials) {
    Map<String, int> counts = {};
    for (var m in materials) {
      counts[m.subject] = (counts[m.subject] ?? 0) + 1;
    }

    final keys = counts.keys.toList();

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: AppTheme.glassCardDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Study Material Usage',
              style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white)),
          const SizedBox(height: 24),
          SizedBox(
            height: 180,
            child: BarChart(BarChartData(
              gridData: const FlGridData(show: false),
              titlesData: FlTitlesData(
                show: true,
                bottomTitles: AxisTitles(
                  sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (value, meta) {
                        int idx = value.toInt();
                        if (idx >= 0 && idx < keys.length) {
                          return Text(keys[idx],
                              style: TextStyle(
                                  color: Colors.white.withOpacity(0.5),
                                  fontSize: 8));
                        }
                        return const Text('');
                      }),
                ),
                leftTitles:
                    const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                topTitles:
                    const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                rightTitles:
                    const AxisTitles(sideTitles: SideTitles(showTitles: false)),
              ),
              borderData: FlBorderData(show: false),
              barGroups: keys.asMap().entries.map((entry) {
                return BarChartGroupData(x: entry.key, barRods: [
                  BarChartRodData(
                      toY: counts[entry.value]!.toDouble(),
                      color: AppTheme.softMint,
                      width: 20,
                      borderRadius:
                          const BorderRadius.vertical(top: Radius.circular(6)))
                ]);
              }).toList(),
            )),
          )
        ],
      ),
    );
  }

  Widget _buildPerformanceCharts() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: AppTheme.glassCardDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Dynamic Performance Analytics',
              style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white)),
          const SizedBox(height: 24),
          SizedBox(
            height: 250,
            child: LineChart(
              LineChartData(
                gridData: FlGridData(
                    show: true,
                    drawVerticalLine: false,
                    getDrawingHorizontalLine: (value) => FlLine(
                        color: Colors.white.withOpacity(0.1), strokeWidth: 1)),
                titlesData: FlTitlesData(
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (value, meta) {
                        switch (value.toInt()) {
                          case 0:
                            return Text('W1',
                                style: TextStyle(
                                    color: Colors.white.withOpacity(0.5)));
                          case 1:
                            return Text('W2',
                                style: TextStyle(
                                    color: Colors.white.withOpacity(0.5)));
                          case 2:
                            return Text('W3',
                                style: TextStyle(
                                    color: Colors.white.withOpacity(0.5)));
                          case 3:
                            return Text('W4',
                                style: TextStyle(
                                    color: Colors.white.withOpacity(0.5)));
                          default:
                            return const Text('');
                        }
                      },
                    ),
                  ),
                  leftTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false)),
                  topTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false)),
                  rightTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false)),
                ),
                borderData: FlBorderData(show: false),
                lineBarsData: [
                  LineChartBarData(
                    spots: const [
                      FlSpot(0, 30),
                      FlSpot(1, 40),
                      FlSpot(2, 50),
                      FlSpot(3, 80)
                    ],
                    isCurved: true,
                    color: AppTheme.softMint,
                    barWidth: 4,
                    dotData: const FlDotData(show: true),
                    belowBarData: BarAreaData(
                        show: true, color: AppTheme.softMint.withOpacity(0.1)),
                  ),
                  LineChartBarData(
                    spots: const [
                      FlSpot(0, 50),
                      FlSpot(1, 30),
                      FlSpot(2, 60),
                      FlSpot(3, 40)
                    ],
                    isCurved: true,
                    color: AppTheme.statusOrange,
                    barWidth: 4,
                    dotData: const FlDotData(show: true),
                    belowBarData: BarAreaData(
                        show: true,
                        color: AppTheme.statusOrange.withOpacity(0.1)),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildLegend(AppTheme.softMint, 'Academic Stability'),
              const SizedBox(width: 24),
              _buildLegend(AppTheme.statusOrange, 'Mental Health Score'),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildLegend(Color color, String text) {
    return Row(
      children: [
        Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(shape: BoxShape.circle, color: color)),
        const SizedBox(width: 8),
        Text(text,
            style:
                TextStyle(color: Colors.white.withOpacity(0.7), fontSize: 12)),
      ],
    );
  }

  Widget _buildWeeklyEvaluationPanel(double taskCompletion) {
    final bool isLow = taskCompletion < 50;
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: AppTheme.glassCardDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                      color: (isLow ? AppTheme.statusOrange : AppTheme.softMint)
                          .withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12)),
                  child: FaIcon(
                      isLow
                          ? FontAwesomeIcons.triangleExclamation
                          : FontAwesomeIcons.circleCheck,
                      color:
                          isLow ? AppTheme.statusOrange : AppTheme.softMint)),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                        isLow
                            ? 'Weekly Evaluation: Low Commitment'
                            : 'Weekly Evaluation: High Achievement',
                        style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 18)),
                    const SizedBox(height: 4),
                    Text(
                        isLow
                            ? 'AI recommendations were poorly followed this week.'
                            : 'You are following AI recommendations perfectly!',
                        style: const TextStyle(color: Colors.grey)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          const Text('Feedback:',
              style:
                  TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
                color: (isLow ? Colors.red : AppTheme.primaryGreen)
                    .withOpacity(0.1),
                border: Border.all(
                    color: (isLow ? Colors.red : AppTheme.primaryGreen)
                        .withOpacity(0.3)),
                borderRadius: BorderRadius.circular(12)),
            child: Text(
                isLow
                    ? 'You did not complete focus exercises this week. Your sleep habits fell below the threshold of 7 hours per night constantly.'
                    : 'Excellent job this week! Your consistency is improving and your focus levels are peaking. Keep maintaining this sleep schedule.',
                style: const TextStyle(color: Colors.white70)),
          ),
        ],
      ),
    );
  }
}
