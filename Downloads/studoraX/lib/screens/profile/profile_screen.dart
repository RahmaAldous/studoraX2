import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/study_provider.dart';
import '../../theme/app_theme.dart';
import '../../widgets/custom_widgets.dart';
import '../main_layout.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _isEditing = false;
  
  late TextEditingController _nameController;
  late TextEditingController _emailController;
  late TextEditingController _univController;
  late TextEditingController _degreeController;
  late TextEditingController _idController;

  @override
  void initState() {
    super.initState();
    final profile = Provider.of<StudyProvider>(context, listen: false).studentProfile;
    _nameController = TextEditingController(text: profile.name);
    _emailController = TextEditingController(text: profile.email);
    _univController = TextEditingController(text: profile.university);
    _degreeController = TextEditingController(text: profile.degree);
    _idController = TextEditingController(text: profile.studentId);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _univController.dispose();
    _degreeController.dispose();
    _idController.dispose();
    super.dispose();
  }

  void _saveProfile() {
    final provider = Provider.of<StudyProvider>(context, listen: false);
    final newProfile = provider.studentProfile.copyWith(
      name: _nameController.text,
      email: _emailController.text,
      university: _univController.text,
      degree: _degreeController.text,
      studentId: _idController.text,
    );
    provider.updateProfile(newProfile);
    setState(() => _isEditing = false);
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Profile updated successfully!'),
        backgroundColor: AppTheme.primaryGreen,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final studyProvider = Provider.of<StudyProvider>(context);
    final profile = studyProvider.studentProfile;

    return FoggyBackground(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            // Top Header & Profile Pic
            _buildProfileHeader(profile),
            const SizedBox(height: 32),

            // Navigation Shortcuts Hub
            _buildNavigationHub(context),
            const SizedBox(height: 32),

            // Performance Metrics
            _buildPerformanceGrid(profile),
            const SizedBox(height: 32),

            // Data Sections - Responsive Wrap Layout
            Wrap(
              spacing: 20,
              runSpacing: 20,
              alignment: WrapAlignment.start,
              children: [
                _buildSection(
                  title: 'Personal Information',
                  icon: Icons.person_outline,
                  child: Column(
                    children: [
                      _buildEditableField('Full Name', _nameController, Icons.badge_outlined),
                      _buildEditableField('Email Address', _emailController, Icons.alternate_email),
                      _buildEditableField('Student ID', _idController, Icons.pin_outlined),
                    ],
                  ),
                ),
                _buildSection(
                  title: 'Academic Information',
                  icon: Icons.school_outlined,
                  child: Column(
                    children: [
                      _buildEditableField('University', _univController, Icons.account_balance_outlined),
                      _buildEditableField('Degree / Major', _degreeController, Icons.history_edu_outlined),
                      _buildStaticInfoRow('Academic Year', profile.academicYear, Icons.calendar_today_outlined),
                    ],
                  ),
                ),
                _buildSection(
                  title: 'Study & Lifestyle Stats',
                  icon: Icons.analytics_outlined,
                  child: Column(
                    children: [
                       _buildStatProgessRow('Daily Study Goal', profile.studyHoursPreference, 16, 'hrs', Colors.blueAccent),
                       _buildStatProgessRow('Sleep Target', profile.sleepHoursPreference, 12, 'hrs', Colors.purpleAccent),
                       _buildStaticInfoRow('Sleep Quality', profile.sleepQuality, Icons.nightlight_outlined),
                       _buildStaticInfoRow('Physical Activity', profile.physicalActivity, Icons.fitness_center_outlined),
                       _buildStaticInfoRow('Peak Focus Time', profile.studyTimePreference, Icons.wb_sunny_outlined),
                    ],
                  ),
                ),
                _buildSection(
                  title: 'Passion & Skills',
                  icon: Icons.psychology_outlined,
                  child: Column(
                    children: [
                      _buildStatProgessRow('Passion Level', profile.passionLevel, 10, '/10', Colors.orangeAccent),
                      _buildStatProgessRow('Time Management', profile.timeManagement, 10, '/10', AppTheme.softMint),
                      _buildStatProgessRow('Communication', profile.communication, 10, '/10', Colors.blue),
                      _buildStatProgessRow('Teamwork', profile.teamwork, 10, '/10', Colors.pinkAccent),
                    ],
                  ),
                ),
                _buildSection(
                  title: 'AI Recommendations',
                  icon: Icons.auto_awesome_outlined,
                  isAi: true,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'AI suggestions based on your data:',
                        style: TextStyle(color: Colors.white70, fontSize: 13),
                      ),
                      const SizedBox(height: 12),
                      _buildAiInsightCard('Increase focus sessions in the Early Morning.'),
                      _buildAiInsightCard('Sleep quality is inconsistent; set a fixed time.'),
                      _buildAiInsightCard('Academic stability is high! Take more challenges.'),
                    ],
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 50),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileHeader(StudentProfile profile) {
    return FadeInDown(
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Profile', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white)),
              IconButton(
                onPressed: () {
                  if (_isEditing) {
                    _saveProfile();
                  } else {
                    setState(() => _isEditing = true);
                  }
                },
                icon: Icon(_isEditing ? Icons.save : Icons.edit, color: AppTheme.softMint, size: 28),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Stack(
            children: [
              Container(
                width: 120,
                height: 120,
                padding: const EdgeInsets.all(3),
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(colors: [AppTheme.softMint, AppTheme.accentGreen]),
                ),
                child: Container(
                  decoration: const BoxDecoration(shape: BoxShape.circle, color: AppTheme.darkGreen),
                  child: const Center(
                    child: Icon(Icons.person, size: 70, color: Colors.white24),
                  ),
                ),
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: const BoxDecoration(color: AppTheme.softMint, shape: BoxShape.circle),
                  child: const Icon(Icons.camera_alt, size: 16, color: AppTheme.darkGreen),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(profile.name, style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
          Text(profile.email, style: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: 14)),
        ],
      ),
    );
  }

  Widget _buildNavigationHub(BuildContext context) {
    return FadeInDown(
      delay: const Duration(milliseconds: 100),
      child: Wrap(
        spacing: 12,
        runSpacing: 12,
        alignment: WrapAlignment.center,
        children: [
          _buildNavButton(context, 'Organizer', Icons.menu_book_rounded, 4),
          _buildNavButton(context, 'Tasks', Icons.task_alt_rounded, 6),
          _buildNavButton(context, 'Materials', Icons.folder_open_rounded, 5),
          _buildNavButton(context, 'Report', Icons.bar_chart_rounded, 8),
          _buildNavButton(context, 'Settings', Icons.settings_outlined, 12),
        ],
      ),
    );
  }

  Widget _buildNavButton(BuildContext context, String label, IconData icon, int index) {
    return InkWell(
      onTap: () {
        // Navigate by switching Tab in MainLayout
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => MainLayout(initialIndex: index)),
          (route) => false,
        );
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.05),
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: Colors.white.withOpacity(0.1)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: AppTheme.softMint, size: 18),
            const SizedBox(width: 8),
            Text(label, style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }

  Widget _buildPerformanceGrid(StudentProfile profile) {
    return FadeInUp(
      child: Wrap(
        spacing: 12,
        runSpacing: 12,
        alignment: WrapAlignment.center,
        children: [
          _buildPerformanceCard('Stability', '88%', Icons.trending_up, AppTheme.softMint),
          _buildPerformanceCard('Focus', '${profile.focusEffectiveness.toInt()}0%', Icons.psychology, Colors.blueAccent),
          _buildPerformanceCard('Passion', '${profile.passionLevel.toInt()}0%', Icons.favorite, Colors.orangeAccent),
          _buildPerformanceCard('Life Sat.', '${profile.lifeSatisfaction.toInt()}0%', Icons.wb_sunny, Colors.purpleAccent),
        ],
      ),
    );
  }

  Widget _buildPerformanceCard(String label, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: AppTheme.glassCardDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: color.withOpacity(0.5), size: 16),
              const SizedBox(width: 8),
              Text(
                value,
                style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(label, style: const TextStyle(color: Colors.white54, fontSize: 11)),
        ],
      ),
    );
  }

  Widget _buildSection({required String title, required IconData icon, required Widget child, bool isAi = false}) {
    final screenWidth = MediaQuery.of(context).size.width;
    // Calculate a responsive width: Full width on mobile, approx half or less on larger screens
    final double cardWidth = screenWidth > 900 ? (screenWidth - 100) / 2.2 : (screenWidth > 600 ? screenWidth - 48 : screenWidth - 48);

    return FadeInUp(
      child: Container(
        width: cardWidth,
        padding: const EdgeInsets.all(20),
        decoration: AppTheme.glassCardDecoration,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Icon(icon, color: isAi ? Colors.purpleAccent : AppTheme.softMint, size: 20),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    title,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: isAi ? Colors.purpleAccent : Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
                if (isAi) ...[
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(color: Colors.purpleAccent.withOpacity(0.2), borderRadius: BorderRadius.circular(8)),
                    child: const Text('AI', style: TextStyle(color: Colors.purpleAccent, fontSize: 8, fontWeight: FontWeight.bold)),
                  ),
                ]
              ],
            ),
            const SizedBox(height: 16),
            child,
          ],
        ),
      ),
    );
  }

  Widget _buildEditableField(String label, TextEditingController controller, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: controller,
        enabled: _isEditing,
        style: const TextStyle(color: Colors.white, fontSize: 15),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: TextStyle(color: Colors.white.withOpacity(0.5)),
          prefixIcon: Icon(icon, color: AppTheme.softMint.withOpacity(0.5), size: 20),
          isDense: true,
          enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.white.withOpacity(0.1))),
          focusedBorder: const UnderlineInputBorder(borderSide: BorderSide(color: AppTheme.softMint)),
          disabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.white.withOpacity(0.05))),
        ),
      ),
    );
  }

  Widget _buildStaticInfoRow(String label, String value, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Icon(icon, color: Colors.white38, size: 18),
          const SizedBox(width: 12),
          Text(label, style: const TextStyle(color: Colors.white54, fontSize: 14)),
          const Spacer(),
          Text(value, style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }

  Widget _buildStatProgessRow(String label, double value, double max, String unit, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(label, style: const TextStyle(color: Colors.white70, fontSize: 13)),
              Text('${value.toStringAsFixed(1)}$unit', style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 13)),
            ],
          ),
          const SizedBox(height: 4),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: value / max,
              backgroundColor: Colors.white.withOpacity(0.05),
              valueColor: AlwaysStoppedAnimation<Color>(color.withOpacity(0.7)),
              minHeight: 3,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAiInsightCard(String text) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.purpleAccent.withOpacity(0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.purpleAccent.withOpacity(0.1)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.lightbulb_outline, color: Colors.purpleAccent, size: 16),
          const SizedBox(width: 12),
          Expanded(child: Text(text, style: const TextStyle(color: Colors.white70, fontSize: 13, height: 1.4))),
        ],
      ),
    );
  }
}
