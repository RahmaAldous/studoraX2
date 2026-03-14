import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../widgets/custom_widgets.dart';
import '../analytics/recommendations_screen.dart';
import 'package:url_launcher/url_launcher.dart';

class MentalHealthScreen extends StatelessWidget {
  const MentalHealthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return FoggyBackground(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title Header
            FadeInDown(
              child: const Text(
                'Mental Well-being',
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white),
              ),
            ),
            const SizedBox(height: 8),
            FadeInDown(
              delay: const Duration(milliseconds: 100),
              child: Text(
                'Cultivating resilience and focus for a balanced academic journey.',
                style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 16),
              ),
            ),
            const SizedBox(height: 32),

            // AI Insight Card - Pulse Check
            FadeInUp(
              child: Container(
                padding: const EdgeInsets.all(24),
                decoration: AppTheme.glassCardDecoration.copyWith(
                  gradient: LinearGradient(
                    colors: [
                      Colors.purpleAccent.withOpacity(0.1),
                      AppTheme.accentGreen.withOpacity(0.05),
                    ],
                  ),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.psychology_outlined, color: Colors.purpleAccent, size: 32),
                    const SizedBox(width: 20),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('AI Mental Pulse',
                              style: TextStyle(color: Colors.purpleAccent, fontWeight: FontWeight.bold, fontSize: 14)),
                          const SizedBox(height: 4),
                          Text(
                            'Your stress levels tend to rise on Wednesday evenings. Pre-emptive relaxation techniques are recommended.',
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

            // Scientific Guidance Sections
            _buildSectionHeader('Support & Techniques'),
            const SizedBox(height: 16),
            
            _buildSupportCard(
              'Stress Management',
              'The "Box Breathing" technique: Inhale 4s, Hold 4s, Exhale 4s, Hold 4s. Repeat 4 times to calm your nervous system.',
              Icons.air_rounded,
              Colors.tealAccent,
            ),
            const SizedBox(height: 16),
            _buildSupportCard(
              'Focus Improvement',
              'Deep Work Strategy: Minimize environmental noise and digital notifications for 90-minute blocks of intense focus.',
              Icons.center_focus_strong_outlined,
              Colors.blueAccent,
            ),
            const SizedBox(height: 16),
            _buildSupportCard(
              'Emotional Balance',
              'Gratitude Journaling: Writing three things you are grateful for each day can significantly reduce cortisol levels.',
              Icons.favorite_outline_rounded,
              Colors.pinkAccent,
            ),
            const SizedBox(height: 32),

            // Hover-effect interactive tips
            _buildSectionHeader('Mini Tips for Daily Calm'),
            const SizedBox(height: 16),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildQuickTip('5-Min Meditation', Icons.self_improvement, Colors.purpleAccent),
                  _buildQuickTip('Digital Detox', Icons.phonelink_erase_rounded, Colors.orangeAccent),
                  _buildQuickTip('Mindful Walking', Icons.directions_walk_rounded, Colors.greenAccent),
                  _buildQuickTip('Social Connection', Icons.chat_bubble_outline_rounded, Colors.blueAccent),
                ],
              ),
            ),
            const SizedBox(height: 32),

            // Related Recommendations
            _buildSectionHeader('Your Mental Health Plan'),
            const SizedBox(height: 16),
            const RecommendationCard(
              title: 'Meditation Session',
              description: 'Based on your recent stress score of 7/10, a guided meditation is highly recommended.',
              priority: 'High',
              category: 'Mental Well-being',
              icon: Icons.spa_outlined,
              color: Colors.purpleAccent,
            ),
            const SizedBox(height: 32),
            _buildHelpfulResources(),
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

  Widget _buildSupportCard(String title, String content, IconData icon, Color color) {
    return FadeInUp(
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: AppTheme.glassCardDecoration,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color, size: 28),
            const SizedBox(width: 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
                  const SizedBox(height: 12),
                  Text(
                    content,
                    style: TextStyle(color: Colors.white.withOpacity(0.7), fontSize: 14, height: 1.6),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickTip(String label, IconData icon, Color color) {
    return Padding(
      padding: const EdgeInsets.only(right: 16.0),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        decoration: AppTheme.glassCardDecoration.copyWith(
          color: color.withOpacity(0.05),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 30),
            const SizedBox(height: 12),
            Text(label, style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w500)),
          ],
        ),
      ),
    );
  }

  Widget _buildHelpfulResources() {
    final resources = [
      {
        'title': 'Stress Management',
        'desc': 'Practical techniques for managing academic stress and preventing burnout.',
        'icon': Icons.spa_rounded,
        'url': 'https://www.verywellmind.com/tips-to-reduce-stress-3145195'
      },
      {
        'title': 'Overcoming Anxiety',
        'desc': 'Effective strategies to cope with study-related anxiety and exam pressure.',
        'icon': Icons.self_improvement_rounded,
        'url': 'https://www.anxietyuk.org.uk/study-anxiety/'
      },
      {
        'title': 'Focus & Concentration',
        'desc': 'Cognitive methods to improve your attention span and mental clarity.',
        'icon': Icons.center_focus_strong_rounded,
        'url': 'https://www.healthline.com/health/mental-health/how-to-improve-concentration'
      },
      {
        'title': 'Mindfulness Guide',
        'desc': 'A beginner\'s guide to meditation and staying present during your studies.',
        'icon': Icons.psychology_rounded,
        'url': 'https://www.mindful.org/how-to-meditate/'
      },
      {
        'title': 'Emotional Well-being',
        'desc': 'Tips for maintaining a positive mindset and emotional resilience.',
        'icon': Icons.favorite_rounded,
        'url': 'https://www.nimh.nih.gov/health/topics/caring-for-your-mental-health'
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader('Helpful Resources'),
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
                      child: const Text('Read Article', style: TextStyle(color: AppTheme.softMint, fontWeight: FontWeight.bold, fontSize: 12)),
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
