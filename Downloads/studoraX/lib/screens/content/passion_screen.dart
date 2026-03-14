import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../widgets/custom_widgets.dart';
import '../analytics/recommendations_screen.dart';
import 'package:url_launcher/url_launcher.dart';

class PassionScreen extends StatelessWidget {
  const PassionScreen({super.key});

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
                'Passion & Growth',
                style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.white),
              ),
            ),
            const SizedBox(height: 8),
            FadeInDown(
              delay: const Duration(milliseconds: 100),
              child: Text(
                'Exploring interests and aligning your academic path with your core values.',
                style: TextStyle(
                    color: Colors.white.withOpacity(0.6), fontSize: 16),
              ),
            ),
            const SizedBox(height: 32),

            // AI Interest Analysis
            FadeInUp(
              child: Container(
                padding: const EdgeInsets.all(24),
                decoration: AppTheme.glassCardDecoration.copyWith(
                  gradient: LinearGradient(
                    colors: [
                      Colors.orangeAccent.withOpacity(0.1),
                      AppTheme.accentGreen.withOpacity(0.05),
                    ],
                  ),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.auto_awesome,
                        color: Colors.orangeAccent, size: 32),
                    const SizedBox(width: 20),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('AI Interest Analysis',
                              style: TextStyle(
                                  color: Colors.orangeAccent,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14)),
                          const SizedBox(height: 4),
                          Text(
                            'Your engagement with "Computer Science" is currently at 92%. You show high potential for R&D roles.',
                            style: TextStyle(
                                color: Colors.white.withOpacity(0.9),
                                fontSize: 15),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 32),

            _buildSectionHeader('Exploring Your Potential'),
            const SizedBox(height: 16),

            _buildGrowthCard(
              'Discovering Interests',
              'Academic passion comes from "Flow". Notice which subjects make you lose track of time—that is where your true interest lies.',
              Icons.search_rounded,
              Colors.lightBlueAccent,
            ),
            const SizedBox(height: 16),
            _buildGrowthCard(
              'Career Exploration',
              'Link your current subjects to real-world roles. If you love Algorithms, consider Software Engineering or Data Science.',
              Icons.work_outline_rounded,
              Colors.orangeAccent,
            ),
            const SizedBox(height: 16),
            _buildGrowthCard(
              'Motivation Improvement',
              'Focus on "Internal Motivation". Why did you choose this field? Reconnecting with your "Why" can boost study endurance by 40%.',
              Icons.rocket_launch_outlined,
              Colors.redAccent,
            ),
            const SizedBox(height: 32),

            _buildSectionHeader('Long-term Planning'),
            const SizedBox(height: 16),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              childAspectRatio: 1.2,
              children: [
                _buildGoalCard(
                    'Skill Mapping',
                    'Visualize your future professional identity.',
                    Icons.map_outlined),
                _buildGoalCard(
                    'Dream Goal',
                    'Set a high-level vision for your career.',
                    Icons.flag_outlined),
              ],
            ),
            const SizedBox(height: 32),

            _buildSectionHeader('Passion Boosting Actions'),
            const SizedBox(height: 16),
            const RecommendationCard(
              title: 'Career Research Task',
              description:
                  'Research 3 job titles related to your major to increase relevance and motivation.',
              priority: 'Medium',
              category: 'Passion & Career',
              icon: Icons.find_in_page_outlined,
              color: Colors.orangeAccent,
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
        style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: AppTheme.softMint),
      ),
    );
  }

  Widget _buildGrowthCard(
      String title, String content, IconData icon, Color color) {
    return FadeInUp(
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: AppTheme.glassCardDecoration,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: color, size: 24),
                const SizedBox(width: 12),
                Text(title,
                    style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 18)),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              content,
              style: TextStyle(
                  color: Colors.white.withOpacity(0.7),
                  fontSize: 14,
                  height: 1.6),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGoalCard(String title, String subtitle, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: AppTheme.glassCardDecoration,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: AppTheme.softMint, size: 30),
          const SizedBox(height: 12),
          Text(title,
              style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 15)),
          const SizedBox(height: 4),
          Text(subtitle,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.white54, fontSize: 10)),
        ],
      ),
    );
  }

  Widget _buildHelpfulResources() {
    final resources = [
      {
        'title': 'Discover Academic Passion',
        'desc':
            'How to identify the subjects that truly excite and inspire you.',
        'icon': Icons.auto_awesome_rounded,
        'url':
            'https://www.oxford-royale.com/articles/finding-academic-passion/'
      },
      {
        'title': 'Finding Motivation',
        'desc':
            'Practical tips to stay motivated throughout your academic career.',
        'icon': Icons.bolt_rounded,
        'url': 'https://www.grammarly.com/blog/motivation-to-study/'
      },
      {
        'title': 'Exploring Career Interests',
        'desc':
            'Methods to research and align your major with future career goals.',
        'icon': Icons.work_outline_rounded,
        'url': 'https://www.coursera.org/articles/career-exploration'
      },
      {
        'title': 'Setting Long-Term Goals',
        'desc':
            'A framework for establishing and achieving significant life and career objectives.',
        'icon': Icons.flag_rounded,
        'url': 'https://www.mindtools.com/page6.html'
      },
      {
        'title': 'Academic Curiosity',
        'desc':
            'Cultivating a deep desire to learn and explore beyond the curriculum.',
        'icon': Icons.lightbulb_rounded,
        'url':
            'https://www.edutopia.org/article/cultivating-curiosity-classroom'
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

  Widget _buildResourceCard(
      String title, String desc, IconData icon, String url) {
    return FadeInUp(
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(20),
        decoration: AppTheme.glassCardDecoration,
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                  color: AppTheme.softMint.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12)),
              child: Icon(icon, color: AppTheme.softMint, size: 28),
            ),
            const SizedBox(width: 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16)),
                  const SizedBox(height: 4),
                  Text(desc,
                      style: TextStyle(
                          color: Colors.white.withOpacity(0.5), fontSize: 12)),
                  const SizedBox(height: 12),
                  InkWell(
                    onTap: () async {
                      final Uri uri = Uri.parse(url);
                      if (!await launchUrl(uri)) {
                        throw Exception('Could not launch $url');
                      }
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                          color: AppTheme.softMint.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8)),
                      child: const Text('Learn More',
                          style: TextStyle(
                              color: AppTheme.softMint,
                              fontWeight: FontWeight.bold,
                              fontSize: 12)),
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
