import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/locale_provider.dart';
import '../../theme/app_theme.dart';
import '../../widgets/custom_widgets.dart';
import '../auth/login_screen.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  // General State
  bool _darkMode = true;
  String _preferredTime = 'Morning';

  // Data Privacy State
  bool _aiAnalyzeStudyData = true;
  bool _storeAcademicHistory = true;
  bool _shareAnonymizedData = false;
  String _profileVisibility = 'Private';

  // Activity Tracking State
  bool _trackStudyActivity = true;
  bool _trackTaskCompletion = true;
  bool _trackWeeklyProductivity = true;

  // AI Personalization State
  bool _personalizedRecommendations = true;
  bool _aiStudyPlanGeneration = true;
  bool _aiAnalyzeMentalHealth = true;

  // Notifications & Reminders State
  bool _studyReminders = true;
  bool _weeklyPerformanceNotifications = true;
  bool _recommendationAlerts = true;

  // Account Security State
  bool _twoFactorEnabled = false;

  @override
  Widget build(BuildContext context) {
    final lp = Provider.of<LocaleProvider>(context);

    return FoggyBackground(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FadeInDown(
              child: const Text(
                'Application Settings',
                style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.white),
              ),
            ),
            const SizedBox(height: 32),

            // General Settings
            _buildSettingsSection('General', [
              _buildLanguageSelector(lp),
              _buildToggleSetting('Dark Mode', 'Enable immersive dark theme',
                  _darkMode, (v) => setState(() => _darkMode = v)),
              _buildDropdownSetting(
                  'Preferred Study Time',
                  ['Morning', 'Afternoon', 'Evening', 'Late Night'],
                  _preferredTime,
                  (v) => setState(() => _preferredTime = v!)),
            ]),

            // Privacy & Security Heading
            Padding(
              padding: const EdgeInsets.only(top: 8, bottom: 16),
              child: FadeInLeft(
                child: const Text(
                  'Privacy & Security',
                  style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.softMint),
                ),
              ),
            ),

            // Data Privacy
            _buildSettingsSection('Data Privacy', [
              _buildToggleSetting(
                  'AI Study Analysis',
                  'Allow AI to analyze my study data',
                  _aiAnalyzeStudyData,
                  (v) => setState(() => _aiAnalyzeStudyData = v)),
              _buildToggleSetting(
                  'Academic History',
                  'Allow system to store academic analysis history',
                  _storeAcademicHistory,
                  (v) => setState(() => _storeAcademicHistory = v)),
              _buildToggleSetting(
                  'Feedback Program',
                  'Share anonymized learning data to improve AI recommendations',
                  _shareAnonymizedData,
                  (v) => setState(() => _shareAnonymizedData = v)),
            ]),

            // Profile Visibility
            _buildSettingsSection('Profile Visibility', [
              _buildDropdownSetting(
                  'Visibility Level',
                  ['Private', 'Only me', 'Shared with instructors'],
                  _profileVisibility,
                  (v) => setState(() => _profileVisibility = v!)),
            ]),

            // Activity Tracking
            _buildSettingsSection('Activity Tracking', [
              _buildToggleSetting(
                  'Study Activity',
                  'Track study activity for analytics',
                  _trackStudyActivity,
                  (v) => setState(() => _trackStudyActivity = v)),
              _buildToggleSetting(
                  'Task Progress',
                  'Track task completion progress',
                  _trackTaskCompletion,
                  (v) => setState(() => _trackTaskCompletion = v)),
              _buildToggleSetting(
                  'Productivity Patterns',
                  'Track weekly productivity patterns',
                  _trackWeeklyProductivity,
                  (v) => setState(() => _trackWeeklyProductivity = v)),
            ]),

            // AI Personalization
            _buildSettingsSection('AI Personalization', [
              _buildToggleSetting(
                  'Personalized AI',
                  'Enable personalized AI recommendations',
                  _personalizedRecommendations,
                  (v) => setState(() => _personalizedRecommendations = v)),
              _buildToggleSetting(
                  'Study Plan Gen',
                  'Enable AI study plan generation',
                  _aiStudyPlanGeneration,
                  (v) => setState(() => _aiStudyPlanGeneration = v)),
              _buildToggleSetting(
                  'Mental Health AI',
                  'Allow AI to analyze mental health form responses',
                  _aiAnalyzeMentalHealth,
                  (v) => setState(() => _aiAnalyzeMentalHealth = v)),
            ]),

            // Notifications & Reminders
            _buildSettingsSection('Notifications & Reminders', [
              _buildToggleSetting(
                  'Study Reminders',
                  'Get notified when it is time to study',
                  _studyReminders,
                  (v) => setState(() => _studyReminders = v)),
              _buildToggleSetting(
                  'Weekly Reports',
                  'Weekly performance report notifications',
                  _weeklyPerformanceNotifications,
                  (v) => setState(() => _weeklyPerformanceNotifications = v)),
              _buildToggleSetting(
                  'AI Rec Alerts',
                  'AI recommendation alerts',
                  _recommendationAlerts,
                  (v) => setState(() => _recommendationAlerts = v)),
            ]),

            // Account Security
            _buildSettingsSection('Account Security', [
              _buildActionSetting('Change Password', 'Keep your account secure',
                  Icons.lock_outline, () {}),
              _buildToggleSetting(
                  'Two-Factor Auth',
                  'Enable additional security for your account',
                  _twoFactorEnabled,
                  (v) => setState(() => _twoFactorEnabled = v)),
              _buildActionSetting(
                  'Logout', 'Sign out of your session', Icons.logout, () {
                Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const LoginScreen()));
              }, color: AppTheme.statusRed),
            ]),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingsSection(String title, List<Widget> children) {
    return FadeInUp(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16.0),
            child: Text(title.toUpperCase(),
                style: const TextStyle(
                    color: AppTheme.softMint,
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                    letterSpacing: 1.5)),
          ),
          Container(
            decoration: AppTheme.glassCardDecoration,
            child: Column(
              children: children,
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _buildLanguageSelector(LocaleProvider lp) {
    final isAr = lp.isArabic;
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text('App Language',
              style: TextStyle(color: Colors.white, fontSize: 16)),
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.05),
                borderRadius: BorderRadius.circular(10)),
            child: Row(
              children: [
                _buildLangButton(
                    'EN', !isAr, () => lp.setLocale(const Locale('en'))),
                _buildLangButton(
                    'AR', isAr, () => lp.setLocale(const Locale('ar'))),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLangButton(String label, bool active, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: active ? AppTheme.softMint : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(label,
            style: TextStyle(
                color: active ? AppTheme.darkGreen : Colors.white54,
                fontWeight: FontWeight.bold,
                fontSize: 12)),
      ),
    );
  }

  Widget _buildToggleSetting(
      String title, String subtitle, bool value, ValueChanged<bool> onChanged) {
    return ListTile(
      title: Text(title,
          style: const TextStyle(color: Colors.white, fontSize: 16)),
      subtitle: Text(subtitle,
          style: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: 12)),
      trailing: Switch(
        value: value,
        onChanged: onChanged,
        activeColor: AppTheme.softMint,
        activeTrackColor: AppTheme.softMint.withOpacity(0.3),
      ),
    );
  }

  Widget _buildActionSetting(
      String title, String subtitle, IconData icon, VoidCallback onTap,
      {Color? color}) {
    return ListTile(
      onTap: onTap,
      leading: Icon(icon, color: color ?? Colors.white70),
      title: Text(title,
          style: TextStyle(color: color ?? Colors.white, fontSize: 16)),
      subtitle: Text(subtitle,
          style: TextStyle(
              color: (color ?? Colors.white).withOpacity(0.5), fontSize: 12)),
      trailing: Icon(Icons.chevron_right,
          color: (color ?? Colors.white).withOpacity(0.3)),
    );
  }

  Widget _buildDropdownSetting(String title, List<String> options, String value,
      ValueChanged<String?> onChanged) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title,
              style: const TextStyle(color: Colors.white, fontSize: 16)),
          Theme(
            data: Theme.of(context)
                .copyWith(canvasColor: AppTheme.backgroundColor),
            child: DropdownButton<String>(
              value: value,
              underline: const SizedBox(),
              items: options.map((String val) {
                return DropdownMenuItem<String>(
                  value: val,
                  child: Text(val, style: const TextStyle(color: Colors.white)),
                );
              }).toList(),
              onChanged: onChanged,
            ),
          ),
        ],
      ),
    );
  }
}
