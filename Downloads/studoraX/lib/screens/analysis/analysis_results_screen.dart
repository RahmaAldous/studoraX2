import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../theme/app_theme.dart';
import '../../widgets/custom_widgets.dart';

class AnalysisResultsScreen extends StatelessWidget {
  const AnalysisResultsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FoggyBackground(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              FadeInDown(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'AI Intelligent Report',
                      style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white),
                    ),
                    CircleAvatar(
                      backgroundColor: AppTheme.softMint.withOpacity(0.2),
                      child: const Icon(Icons.analytics_outlined, color: AppTheme.softMint),
                    )
                  ],
                ),
              ),
              const SizedBox(height: 32),
              
              // Weaknesses PieChart Analysis
              FadeInUp(
                child: Container(
                  height: 320,
                  padding: const EdgeInsets.all(24),
                  decoration: AppTheme.glassCardDecoration,
                  child: Column(
                    children: [
                      const Text('Identified Critical Weaknesses', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20, color: Colors.white)),
                      const SizedBox(height: 24),
                      Expanded(
                        child: PieChart(
                          PieChartData(
                            sections: [
                              PieChartSectionData(color: AppTheme.statusRed, value: 40, title: 'Time Mgt', radius: 60, titleStyle: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
                              PieChartSectionData(color: AppTheme.statusOrange, value: 30, title: 'Sleep', radius: 60, titleStyle: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
                              PieChartSectionData(color: AppTheme.softMint, value: 20, title: 'Stress', radius: 60, titleStyle: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
                              PieChartSectionData(color: Colors.white.withOpacity(0.3), value: 10, title: 'Diet', radius: 60, titleStyle: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
                            ],
                            centerSpaceRadius: 50,
                            sectionsSpace: 4,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 32),
              
              // Core Recommendations Header
              FadeInUp(
                delay: const Duration(milliseconds: 200),
                child: const Text('Personalized AI Recommendations', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white)),
              ),
              const SizedBox(height: 24),
              
              // Actionable Recommendation Cards
              FadeInUp(
                delay: const Duration(milliseconds: 300),
                child: _buildRecommendationCard('Fix Sleep Schedule', 'Aim for 7-8 hours of sleep per night to improve cognitive function and retention.', Icons.bed),
              ),
              FadeInUp(
                delay: const Duration(milliseconds: 400),
                child: _buildRecommendationCard('Pomodoro Technique', 'Use 25-minute focus blocks to directly impact your time management weaknesses.', Icons.timer),
              ),
              FadeInUp(
                delay: const Duration(milliseconds: 500),
                child: _buildRecommendationCard('Stress Relief Regimen', 'Consider short 10-min meditation sessions before studying to enhance mental stamina.', Icons.spa),
              ),
              
              const SizedBox(height: 24),
              
              // AI Improvement Plan Strategy
              FadeInUp(
                delay: const Duration(milliseconds: 600),
                child: Container(
                  padding: const EdgeInsets.all(24),
                  decoration: AppTheme.glassCardDecoration,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Row(
                        children: [
                          Icon(Icons.auto_awesome, color: AppTheme.softMint),
                          SizedBox(width: 12),
                          Text('Targeted Improvement Plan', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.white)),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Text('Based on data, adjusting sleep will automatically impact stress handling and memory retention by 15% minimum within two weeks.', style: TextStyle(color: Colors.white.withOpacity(0.7), fontSize: 14)),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppTheme.accentGreen,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          minimumSize: const Size(double.infinity, 50),
                        ),
                        child: const Text('Adopt Automated Plan', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                      )
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  // Unified the Glassmorphism approach inside recommendations layout instead of rigid cards
  Widget _buildRecommendationCard(String title, String desc, IconData icon) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: AppTheme.glassCardDecoration,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: AppTheme.softMint.withOpacity(0.2), shape: BoxShape.circle),
            child: Icon(icon, color: AppTheme.softMint, size: 28),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.white)),
                const SizedBox(height: 8),
                Text(desc, style: TextStyle(color: Colors.white.withOpacity(0.7), fontSize: 14)),
              ],
            ),
          )
        ],
      ),
    );
  }
}
