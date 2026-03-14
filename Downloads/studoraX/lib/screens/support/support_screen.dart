import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../widgets/custom_widgets.dart';

class SupportScreen extends StatefulWidget {
  const SupportScreen({super.key});

  @override
  State<SupportScreen> createState() => _SupportScreenState();
}

class _SupportScreenState extends State<SupportScreen> {
  final ScrollController _scrollController = ScrollController();
  final GlobalKey _howToKey = GlobalKey();
  final GlobalKey _featuresKey = GlobalKey();
  final GlobalKey _faqKey = GlobalKey();
  final GlobalKey _contactKey = GlobalKey();

  void _scrollToSection(GlobalKey key) {
    final context = key.currentContext;
    if (context != null) {
      Scrollable.ensureVisible(context,
          duration: const Duration(milliseconds: 500), curve: Curves.easeInOut);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      body: FoggyBackground(
        child: Column(
          children: [
            _buildHeader(context),
            Expanded(
              child: SingleChildScrollView(
                controller: _scrollController,
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildQuickHelpButtons(),
                    const SizedBox(height: 40),
                    Text('How to Use StudoraX',
                        key: _howToKey, style: _sectionHeaderStyle),
                    const SizedBox(height: 20),
                    _buildHowToGrid(),
                    const SizedBox(height: 48),
                    Text('Feature Explanations',
                        key: _featuresKey, style: _sectionHeaderStyle),
                    const SizedBox(height: 20),
                    _buildFeaturesList(),
                    const SizedBox(height: 48),
                    Text('Frequently Asked Questions',
                        key: _faqKey, style: _sectionHeaderStyle),
                    const SizedBox(height: 20),
                    _buildFAQSection(),
                    const SizedBox(height: 48),
                    Text('Troubleshooting', style: _sectionHeaderStyle),
                    const SizedBox(height: 20),
                    _buildTroubleshootingSection(),
                    const SizedBox(height: 48),
                    Text('Contact Support',
                        key: _contactKey, style: _sectionHeaderStyle),
                    const SizedBox(height: 20),
                    _buildContactForm(),
                    const SizedBox(height: 60),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.02),
        border:
            Border(bottom: BorderSide(color: Colors.white.withOpacity(0.05))),
      ),
      child: SafeArea(
        bottom: false,
        child: Row(
          children: [
            IconButton(
              icon: const Icon(Icons.arrow_back_ios_new_rounded,
                  color: Colors.white, size: 20),
              onPressed: () => Navigator.pop(context),
            ),
            const SizedBox(width: 16),
            const Text(
              'Help Center',
              style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickHelpButtons() {
    return FadeInDown(
      child: Wrap(
        spacing: 12,
        runSpacing: 12,
        children: [
          _buildQuickButton('Getting Started', Icons.rocket_launch_outlined,
              () => _scrollToSection(_howToKey)),
          _buildQuickButton('System Guide', Icons.auto_stories_outlined,
              () => _scrollToSection(_featuresKey)),
          _buildQuickButton(
              'FAQ', Icons.quiz_outlined, () => _scrollToSection(_faqKey)),
          _buildQuickButton('Contact Support', Icons.support_agent_rounded,
              () => _scrollToSection(_contactKey)),
        ],
      ),
    );
  }

  Widget _buildQuickButton(String label, IconData icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: AppTheme.glassCardDecoration.copyWith(
          color: Colors.white.withOpacity(0.05),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: AppTheme.softMint, size: 20),
            const SizedBox(width: 10),
            Text(label,
                style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 13)),
          ],
        ),
      ),
    );
  }

  Widget _buildHowToGrid() {
    final steps = [
      {
        'title': 'Create Account',
        'desc': 'Sign up with your university email to begin your journey.',
        'icon': Icons.person_add_outlined
      },
      {
        'title': 'Analysis Forms',
        'desc':
            'Fill out lifestyle and mental health forms for AI to know you.',
        'icon': Icons.assignment_outlined
      },
      {
        'title': 'AI Recommendations',
        'desc': 'AI analyzes your data to suggest personalized study steps.',
        'icon': Icons.auto_awesome_outlined
      },
      {
        'title': 'Study Organizer',
        'desc': 'Define subjects and topics to structure your academic load.',
        'icon': Icons.menu_book_outlined
      },
      {
        'title': 'Upload Materials',
        'desc': 'Keep all your PDFs and notes organized by subject.',
        'icon': Icons.upload_file_rounded
      },
      {
        'title': 'Study Planner',
        'desc': 'Manually plan your day with our flexible grid columns.',
        'icon': Icons.calendar_view_day_rounded
      },
      {
        'title': 'AI Weekly Tasks',
        'desc': 'Automatic tasks generated from your weekly priorities.',
        'icon': Icons.task_alt
      },
      {
        'title': 'Dashboard',
        'desc': 'Real-time overview of your performance and progress metrics.',
        'icon': Icons.speed_rounded
      },
      {
        'title': 'Weekly Reports',
        'desc': 'Detailed feedback on your study patterns every weekend.',
        'icon': Icons.bar_chart_rounded
      },
    ];

    return Wrap(
      spacing: 16,
      runSpacing: 16,
      children: steps.asMap().entries.map((entry) {
        final index = entry.key;
        final step = entry.value;
        return FadeInUp(
          delay: Duration(milliseconds: index * 100),
          child: _buildHowToStepCard(
            step['title'] as String,
            step['desc'] as String,
            step['icon'] as IconData,
          ),
        );
      }).toList(),
    );
  }

  Widget _buildHowToStepCard(String title, String desc, IconData icon) {
    final cardWidth = (MediaQuery.of(context).size.width - 64) / 2;

    return Container(
      width: cardWidth,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      decoration: AppTheme.glassCardDecoration,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppTheme.softMint, size: 24),
          const SizedBox(height: 12),
          Text(title,
              style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                  height: 1.2)),
          const SizedBox(height: 6),
          Text(desc,
              style: TextStyle(
                  color: Colors.white.withOpacity(0.5),
                  fontSize: 11,
                  height: 1.3)),
        ],
      ),
    );
  }

  Widget _buildFeaturesList() {
    final features = [
      {
        'title': 'Dashboard',
        'desc': 'Central hub for quick stats.',
        'goal': 'Achieve total clarity on your current status.',
        'icon': Icons.grid_view_rounded
      },
      {
        'title': 'Study Organizer',
        'desc': 'Structured subject management.',
        'goal': 'Achieve perfect academic organization.',
        'icon': Icons.list_alt_rounded
      },
      {
        'title': 'Materials Manager',
        'desc': 'Cloud-synced resource bank.',
        'goal': 'Never lose a study document again.',
        'icon': Icons.folder_open_rounded
      },
      {
        'title': 'AI Recommendations',
        'desc': 'Smart adaptive suggestions.',
        'goal': 'Optimization of study time based on science.',
        'icon': Icons.tips_and_updates_outlined
      },
      {
        'title': 'Task Manager',
        'desc': 'Hybrid AI & Manual task list.',
        'goal': 'Consistent completion of academic goals.',
        'icon': Icons.check_circle_outline_rounded
      },
      {
        'title': 'Progress Timeline',
        'desc': 'Visual history of growth.',
        'goal': 'Maintain long-term motivation and focus.',
        'icon': Icons.timeline_rounded
      },
      {
        'title': 'Lifestyle Insights',
        'desc': 'Habit and routine optimization.',
        'goal': 'Achieve peak physical and mental performance.',
        'icon': Icons.nightlight_outlined
      },
      {
        'title': 'Mental Health',
        'desc': 'Stress & focus tracker.',
        'goal': 'Achieve balanced mental well-being.',
        'icon': Icons.psychology_outlined
      },
      {
        'title': 'Passion Analysis',
        'desc': 'Interest & career alignment.',
        'goal': 'Align studies with your true calling.',
        'icon': Icons.favorite_border_rounded
      },
      {
        'title': 'Soft Skills',
        'desc': 'Human competence development.',
        'goal': 'Prepare for professional success.',
        'icon': Icons.star_outline_rounded
      },
    ];

    return Column(
      children: features
          .map((f) => FadeInUp(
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
                        child: Icon(f['icon'] as IconData,
                            color: AppTheme.softMint, size: 24),
                      ),
                      const SizedBox(width: 20),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(f['title'] as String,
                                style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16)),
                            const SizedBox(height: 4),
                            Text(f['desc'] as String,
                                style: TextStyle(
                                    color: Colors.white.withOpacity(0.6),
                                    fontSize: 12)),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                const Icon(Icons.star_rounded,
                                    color: Colors.orangeAccent, size: 14),
                                const SizedBox(width: 6),
                                Expanded(
                                    child: Text(f['goal'] as String,
                                        style: const TextStyle(
                                            color: Colors.orangeAccent,
                                            fontSize: 11,
                                            fontWeight: FontWeight.w500))),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ))
          .toList(),
    );
  }

  Widget _buildFAQSection() {
    final faqs = [
      {
        'q': 'How does the AI generate recommendations?',
        'a':
            'Our AI analyzes your student forms (lifestyle, mental health, passion) and cross-references them with scientific academic performance data to suggest optimal study times, techniques, and breaks.'
      },
      {
        'q': 'Is my data private?',
        'a':
            'Absolutely. Your data is encrypted and only used to personalize your experience. You can control data visibility in the Privacy & Security settings.'
      },
      {
        'q': 'Can I edit my study planner?',
        'a':
            'Yes, the Study Planner is fully manual. You can add/remove columns, rename them, and fill in fields as you see fit for your daily schedule.'
      },
      {
        'q': 'How do tasks get generated?',
        'a':
            'Tasks are generated in two ways: Automatically by AI based on your analysis results, or Manually by you in the Study Organizer.'
      },
      {
        'q': 'Can I change my subjects?',
        'a':
            'Yes, subjects are dynamic. You can add or remove them in the Study Organizer, and the system will automatically update across all pages.'
      },
    ];

    return Column(
      children: faqs
          .map((faq) => Container(
                margin: const EdgeInsets.only(bottom: 12),
                decoration: AppTheme.glassCardDecoration,
                child: ExpansionTile(
                  shape: const RoundedRectangleBorder(side: BorderSide.none),
                  title: Text(faq['q']!,
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w600)),
                  iconColor: AppTheme.softMint,
                  collapsedIconColor: Colors.white30,
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                      child: Text(faq['a']!,
                          style: TextStyle(
                              color: Colors.white.withOpacity(0.7),
                              fontSize: 13,
                              height: 1.5)),
                    ),
                  ],
                ),
              ))
          .toList(),
    );
  }

  Widget _buildTroubleshootingSection() {
    final issues = [
      {
        'issue': 'Form not submitting',
        'sol':
            'Ensure all required fields are filled. Check your internet connection.'
      },
      {
        'issue': 'Files not uploading',
        'sol':
            'Ensure file size is under 20MB and you have a stable network connection.'
      },
      {
        'issue': 'Tasks not updating',
        'sol':
            'Try refreshing the dashboard or clearing app cache in device settings.'
      },
      {
        'issue': 'Login issues',
        'sol':
            'Verify your credentials. Use "Forgot Password" if you cannot remember your access code.'
      },
    ];

    return Column(
      children: issues
          .map((i) => Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(16),
                decoration: AppTheme.glassCardDecoration.copyWith(
                  border:
                      Border.all(color: Colors.orangeAccent.withOpacity(0.1)),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.error_outline_rounded,
                        color: Colors.orangeAccent, size: 20),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(i['issue']!,
                              style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14)),
                          const SizedBox(height: 4),
                          Text(i['sol']!,
                              style: TextStyle(
                                  color: Colors.white.withOpacity(0.5),
                                  fontSize: 12)),
                        ],
                      ),
                    ),
                  ],
                ),
              ))
          .toList(),
    );
  }

  Widget _buildContactForm() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: AppTheme.glassCardDecoration,
      child: Column(
        children: [
          const Row(
            children: [
              Icon(Icons.email_outlined, color: AppTheme.softMint, size: 24),
              SizedBox(width: 12),
              Text('Email us: support@studorax.ai',
                  style: TextStyle(color: Colors.white, fontSize: 14)),
            ],
          ),
          const SizedBox(height: 24),
          _buildTextField('Name'),
          const SizedBox(height: 16),
          _buildTextField('Email'),
          const SizedBox(height: 16),
          _buildTextField('Message', maxLines: 4),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Feedback sent successfully!'),
                    backgroundColor: AppTheme.primaryGreen,
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.softMint,
                foregroundColor: AppTheme.darkGreen,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text('Send Message',
                  style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildSmallIconButton('Report Bug', Icons.bug_report_outlined),
              _buildSmallIconButton(
                  'Suggest Feature', Icons.add_to_photos_outlined),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTextField(String label, {int maxLines = 1}) {
    return TextField(
      maxLines: maxLines,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(color: Colors.white.withOpacity(0.5)),
        filled: true,
        fillColor: Colors.white.withOpacity(0.05),
        border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none),
        focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: AppTheme.softMint)),
      ),
    );
  }

  Widget _buildSmallIconButton(String label, IconData icon) {
    return TextButton.icon(
      onPressed: () {},
      icon: Icon(icon, size: 16, color: AppTheme.softMint),
      label: Text(label,
          style: const TextStyle(color: Colors.white70, fontSize: 11)),
    );
  }

  TextStyle get _sectionHeaderStyle => const TextStyle(
      fontSize: 24, fontWeight: FontWeight.bold, color: AppTheme.softMint);
}
