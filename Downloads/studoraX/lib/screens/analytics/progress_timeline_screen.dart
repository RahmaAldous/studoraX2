import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../theme/app_theme.dart';
import '../../widgets/custom_widgets.dart';

class ProgressTimelineScreen extends StatelessWidget {
  const ProgressTimelineScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return FoggyBackground(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FadeInDown(
              child: const Text('Progress Timeline',
                  style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.white)),
            ),
            const SizedBox(height: 32),
            FadeInUp(
              child: _buildChartCard(
                  'Academic Stability Trend', AppTheme.softMint, const [
                FlSpot(0, 40),
                FlSpot(1, 45),
                FlSpot(2, 55),
                FlSpot(3, 75)
              ]),
            ),
            const SizedBox(height: 24),
            FadeInUp(
              delay: const Duration(milliseconds: 200),
              child: _buildChartCard(
                  'Task Completion Trend', Colors.blueAccent, const [
                FlSpot(0, 30),
                FlSpot(1, 35),
                FlSpot(2, 60),
                FlSpot(3, 50)
              ]),
            ),
            const SizedBox(height: 24),
            FadeInUp(
              delay: const Duration(milliseconds: 400),
              child: _buildChartCard(
                  'Mental Health & Passion', AppTheme.statusOrange, const [
                FlSpot(0, 80),
                FlSpot(1, 70),
                FlSpot(2, 65),
                FlSpot(3, 85)
              ]),
            ),
            const SizedBox(height: 24),
            FadeInUp(
              delay: const Duration(milliseconds: 600),
              child: _buildChartCard(
                  'Study Consistency', AppTheme.accentGreen, const [
                FlSpot(0, 20),
                FlSpot(1, 40),
                FlSpot(2, 35),
                FlSpot(3, 60)
              ]),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildChartCard(String title, Color lineColor, List<FlSpot> spots) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: AppTheme.glassCardDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold)),
          const SizedBox(height: 24),
          SizedBox(
            height: 200,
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
                    spots: spots,
                    isCurved: true,
                    color: lineColor,
                    barWidth: 4,
                    dotData: const FlDotData(show: true),
                    belowBarData: BarAreaData(
                        show: true, color: lineColor.withOpacity(0.1)),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
