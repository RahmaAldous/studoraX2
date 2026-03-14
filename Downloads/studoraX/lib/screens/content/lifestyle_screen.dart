import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../widgets/custom_widgets.dart';
import '../analytics/recommendations_screen.dart';
import 'package:url_launcher/url_launcher.dart';

class LifestyleScreen extends StatelessWidget {
  const LifestyleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return FoggyBackground(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FadeInDown(
              child: const Text(
                'Lifestyle & Productivity',
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white),
              ),
            ),
            const SizedBox(height: 8),
            FadeInDown(
              delay: const Duration(milliseconds: 100),
              child: Text(
                'Optimizing your daily routines for peak academic performance.',
                style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 16),
              ),
            ),
            const SizedBox(height: 32),

            // AI Insight Card
            FadeInUp(
              child: Container(
                padding: const EdgeInsets.all(24),
                decoration: AppTheme.glassCardDecoration.copyWith(
                  gradient: LinearGradient(
                    colors: [
                      AppTheme.softMint.withOpacity(0.1),
                      AppTheme.accentGreen.withOpacity(0.05),
                    ],
                  ),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.auto_awesome, color: AppTheme.softMint, size: 32),
                    const SizedBox(width: 20),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('AI Daily Insight',
                              style: TextStyle(color: AppTheme.softMint, fontWeight: FontWeight.bold, fontSize: 14)),
                          const SizedBox(height: 4),
                          Text(
                            'Your focus peaks between 9 AM and 11 AM. Schedule your hardest subjects during this window.',
                            style: TextStyle(color: Colors.white.withOpacity(0.9), fontSize: 15),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 32),

            // Educational Sections
            _buildSectionHeader('Scientific Tips for Students'),
            const SizedBox(height: 16),
            Wrap(
              spacing: 16,
              runSpacing: 16,
              children: [
                _buildInfoCard(
                  'Sleep Quality',
                  'Consistent 7-9 hours of sleep helps memory consolidation and brain toxin clearance.',
                  Icons.bedtime_outlined,
                  Colors.indigoAccent,
                  context,
                ),
                _buildInfoCard(
                  'Daily Routines',
                  'Fixed wake-up times regulate your circadian rhythm, leading to 20% higher alertness.',
                  Icons.wb_sunny_outlined,
                  Colors.orangeAccent,
                  context,
                ),
                _buildInfoCard(
                  'Nutrition',
                  'Complex carbs and Omega-3s provide sustained energy and support neuron health.',
                  Icons.restaurant_outlined,
                  Colors.greenAccent,
                  context,
                ),
                _buildInfoCard(
                  'Physical Activity',
                  'Just 20 mins of exercise increases BDNF, a protein that supports brain plasticity.',
                  Icons.fitness_center_outlined,
                  Colors.redAccent,
                  context,
                ),
              ],
            ),
            const SizedBox(height: 32),

            // Related Recommendations Section
            _buildSectionHeader('Personalized Lifestyle Actions'),
            const SizedBox(height: 16),
            const RecommendationCard(
              title: 'Earlier Sleep Cycle',
              description: 'Adjusting your sleep to start 1 hour earlier will reduce morning brain fog.',
              priority: 'High',
              category: 'Habits',
              icon: Icons.access_time_rounded,
              color: AppTheme.statusOrange,
            ),
            const RecommendationCard(
              title: 'Intermittent Movement',
              description: 'Stand up and stretch for 2 minutes every 40 minutes of studying.',
              priority: 'Medium',
              category: 'Health',
              icon: Icons.accessibility_new_rounded,
              color: Colors.blueAccent,
            ),
            const SizedBox(height: 32),
            _buildLearningResources(),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return FadeInLeft(
      child: Text(
        title,
        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppTheme.softMint),
      ),
    );
  }

  Widget _buildInfoCard(String title, String desc, IconData icon, Color color, BuildContext context) {
    final cardWidth = (MediaQuery.of(context).size.width - 64) / 2; // Subtracting horizontal padding and spacing

    return FadeInUp(
      child: Container(
        width: cardWidth,
        padding: const EdgeInsets.all(16), // Reduced padding
        decoration: AppTheme.glassCardDecoration,
        child: Column(
          mainAxisSize: MainAxisSize.min, // Wrap tightly
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(8), // Reduced internal padding
              decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
              child: Icon(icon, color: color, size: 20),
            ),
            const SizedBox(height: 12),
            Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
            const SizedBox(height: 6),
            Text(
              desc,
              style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 11, height: 1.3),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLearningResources() {
    final resources = [
      {
        'title': 'Study-Life Balance Tips',
        'desc': 'Discover how to maintain a healthy balance between academics and personal life.',
        'icon': Icons.balance_rounded,
        'url': 'https://www.oxbridgeacademy.edu.za/blog/10-tips-for-maintaining-a-healthy-study-life-balance/'
      },
      {
        'title': 'Healthy Daily Routine',
        'desc': 'A step-by-step guide to building a routine that maximizes energy and focus.',
        'icon': Icons.calendar_today_rounded,
        'url': 'https://www.healthline.com/health/morning-routine'
      },
      {
        'title': 'Productivity Habits',
        'desc': 'Learn the top 10 habits of highly successful and productive students.',
        'icon': Icons.bolt_rounded,
        'url': 'https://www.topuniversities.com/blog/10-habits-highly-effective-students'
      },
      {
        'title': 'Sleep Improvement Tips',
        'desc': 'Scientific methods to improve your sleep quality for better memory consolidation.',
        'icon': Icons.bedtime_outlined,
        'url': 'https://www.sleepfoundation.org/sleep-hygiene/healthy-sleep-tips'
      },
      {
        'title': 'Time Management Strategies',
        'desc': 'Master the art of planning and controlling how much time you spend on specific activities.',
        'icon': Icons.timer_outlined,
        'url': 'https://www.lucidchart.com/blog/time-management-strategies-for-students'
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader('Learning Resources'),
        const SizedBox(height: 16),
        ...resources.map((res) => _buildResourceCard(
              res['title'] as String,
              res['desc'] as String,
              res['icon'] as IconData,
              res['url'] as String,
            )),
      ],
    );
  }

  Widget _buildResourceCard(String title, String desc, IconData icon, String url) {
    return FadeInUp(
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(20),
        decoration: AppTheme.glassCardDecoration,
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: AppTheme.softMint.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
              child: Icon(icon, color: AppTheme.softMint, size: 28),
            ),
            const SizedBox(width: 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 4),
                  Text(desc, style: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: 12)),
                  const SizedBox(height: 12),
                  InkWell(
                    onTap: () async {
                      final Uri uri = Uri.parse(url);
                      if (!await launchUrl(uri)) {
                        throw Exception('Could not launch $url');
                      }
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(color: AppTheme.softMint.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
                      child: const Text('Read More', style: TextStyle(color: AppTheme.softMint, fontWeight: FontWeight.bold, fontSize: 12)),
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
}
