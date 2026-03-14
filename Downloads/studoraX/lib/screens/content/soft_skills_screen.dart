import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../widgets/custom_widgets.dart';
import '../analytics/recommendations_screen.dart';
import 'package:url_launcher/url_launcher.dart';

class SoftSkillsScreen extends StatelessWidget {
  const SoftSkillsScreen({super.key});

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
                'Soft Skills Hub',
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white),
              ),
            ),
            const SizedBox(height: 8),
            FadeInDown(
              delay: const Duration(milliseconds: 100),
              child: Text(
                'Developing the essential human skills for professional success.',
                style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 16),
              ),
            ),
            const SizedBox(height: 32),

            // AI Skill Radar
            FadeInUp(
              child: Container(
                padding: const EdgeInsets.all(24),
                decoration: AppTheme.glassCardDecoration.copyWith(
                  gradient: LinearGradient(
                    colors: [
                      Colors.blueAccent.withOpacity(0.1),
                      AppTheme.accentGreen.withOpacity(0.05),
                    ],
                  ),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.star_rounded, color: Colors.blueAccent, size: 32),
                    const SizedBox(width: 20),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('AI Skill Assessment',
                              style: TextStyle(color: Colors.blueAccent, fontWeight: FontWeight.bold, fontSize: 14)),
                          const SizedBox(height: 4),
                          Text(
                            'Your "Time Management" is improving. Focus on "Public Speaking" to balance your profile.',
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

            _buildSectionHeader('Essential Competencies'),
            const SizedBox(height: 16),
            
            _buildSkillCard(
              'Communication',
              'The ability to convey ideas clearly. Practical tip: Practice the "30-second elevator pitch" for your current project.',
              Icons.forum_outlined,
              Colors.cyanAccent,
            ),
            const SizedBox(height: 16),
            _buildSkillCard(
              'Teamwork',
              'Collaboration over competition. Tip: Active listening is 50% of effective teamwork. Give others space to speak.',
              Icons.groups_outlined,
              Colors.indigoAccent,
            ),
            const SizedBox(height: 16),
            _buildSkillCard(
              'Problem Solving',
              'Using logic and creativity to overcome obstacles. Practice "First Principles Thinking" to break down complex tasks.',
              Icons.build_outlined,
              Colors.greenAccent,
            ),
            const SizedBox(height: 16),
            _buildSkillCard(
              'Critical Thinking',
              'Analyzing facts to form a judgment. Question the validity and source of information before accepting it as fact.',
              Icons.lightbulb_outline_rounded,
              Colors.yellowAccent,
            ),
            const SizedBox(height: 32),

            _buildSectionHeader('Skill Development Roadmap'),
            const SizedBox(height: 16),
            const RecommendationCard(
              title: 'Workshop: Public Speaking',
              description: 'Record yourself explaining a concept for 5 minutes and review the video for clarity.',
              priority: 'Low',
              category: 'Development',
              icon: Icons.mic_external_on_outlined,
              color: Colors.blueAccent,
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

  Widget _buildSkillCard(String title, String desc, IconData icon, Color color) {
    return FadeInUp(
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: AppTheme.glassCardDecoration,
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(15)),
              child: Icon(icon, color: color, size: 28),
            ),
            const SizedBox(width: 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
                  const SizedBox(height: 8),
                  Text(desc, style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 13, height: 1.5)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHelpfulResources() {
    final resources = [
      {
        'title': 'Communication Skills Guide',
        'desc': 'Master verbal and non-verbal communication for academic and professional success.',
        'icon': Icons.chat_rounded,
        'url': 'https://www.skillsyouneed.com/ips/communication-skills.html'
      },
      {
        'title': 'Critical Thinking Development',
        'desc': 'Learn how to analyze, evaluate, and synthesize information effectively.',
        'icon': Icons.psychology_rounded,
        'url': 'https://www.criticalthinking.org/pages/defining-critical-thinking/766'
      },
      {
        'title': 'Problem Solving Techniques',
        'desc': 'Acquire structured methods for identifying and resolving complex challenges.',
        'icon': Icons.extension_rounded,
        'url': 'https://www.mindtools.com/pages/article/newTMC_00.htm'
      },
      {
        'title': 'Teamwork & Collaboration',
        'desc': 'Effective strategies for working with others toward a common goal.',
        'icon': Icons.groups_rounded,
        'url': 'https://www.atlassian.com/blog/teamwork/how-to-improve-teamwork-at-work'
      },
      {
        'title': 'Leadership for Students',
        'desc': 'Cultivating leadership qualities and leading teams with inspiration.',
        'icon': Icons.leaderboard_rounded,
        'url': 'https://www.youthleadership.com/'
      },
      {
        'title': 'Presentation Skills',
        'desc': 'Tips for designing and delivering impactful presentations with confidence.',
        'icon': Icons.present_to_all_rounded,
        'url': 'https://www.forbes.com/sites/forbescommunicationscouncil/2021/04/14/15-tips-to-improve-your-public-speaking-skills/'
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
                      child: const Text('Open Guide', style: TextStyle(color: AppTheme.softMint, fontWeight: FontWeight.bold, fontSize: 12)),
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
