import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme/app_theme.dart';
import 'dashboard/dashboard_screen.dart';
import 'input/input_forms_screen.dart';
import 'support/support_screen.dart';
import 'study/study_organizer_screen.dart';
import 'study/course_materials_screen.dart';
import 'tasks/task_manager_screen.dart';
import 'analytics/weekly_report_screen.dart';
import 'analytics/recommendations_screen.dart';
import 'analytics/ai_feedback_screen.dart';
import 'analytics/progress_timeline_screen.dart';

import '../providers/locale_provider.dart';
import 'profile/profile_screen.dart';
import 'settings/settings_screen.dart';
import 'content/lifestyle_screen.dart';
import 'content/mental_health_screen.dart';
import 'content/passion_screen.dart';
import 'content/soft_skills_screen.dart';

class MainLayout extends StatefulWidget {
  final int initialIndex;
  const MainLayout({super.key, this.initialIndex = 1});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  late int _currentIndex;
  bool _isExpanded = true;

  late Set<int> _visibleIndices;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
    _visibleIndices = Set.from(Iterable.generate(15));
  }

  @override
  Widget build(BuildContext context) {
    final lp = Provider.of<LocaleProvider>(context);

    final List<Map<String, dynamic>> menuItems = [
      {
        'label': lp.translate('Profile', 'الملف الشخصي'),
        'icon': Icons.person_outline_rounded,
        'screen': const ProfileScreen()
      },
      {
        'label': lp.translate('Dashboard', 'لوحة التحكم'),
        'icon': Icons.grid_view_rounded,
        'screen': const DashboardScreen()
      },
      {
        'label': lp.translate('Student Form', 'بيانات الطالب'),
        'icon': Icons.assignment_outlined,
        'screen': const InputFormsScreen(initialIndex: 0)
      },
      {
        'label': lp.translate('Study Organizer', 'منظم الدراسة'),
        'icon': Icons.menu_book_outlined,
        'screen': const StudyOrganizerScreen()
      },
      {
        'label': lp.translate('Course Materials', 'مواد المساق'),
        'icon': Icons.folder_open_rounded,
        'screen': const CourseMaterialsScreen()
      },
      {
        'label': lp.translate('Task Manager', 'إدارة المهام'),
        'icon': Icons.task_alt,
        'screen': const TaskManagerScreen()
      },
      {
        'label': lp.translate('Recommendations', 'التوصيات'),
        'icon': Icons.tips_and_updates_outlined,
        'screen': const RecommendationsScreen()
      },
      {
        'label': lp.translate('Weekly Report', 'التقرير الأسبوعي'),
        'icon': Icons.assessment_outlined,
        'screen': const WeeklyReportScreen()
      },
      {
        'label': lp.translate('AI Feedback', 'ملاحظات الذكاء الاصطناعي'),
        'icon': Icons.feedback_outlined,
        'screen': const AIFeedbackScreen()
      },
      {
        'label': lp.translate('Progress Timeline', 'خط زمني للتقدم'),
        'icon': Icons.timeline,
        'screen': const ProgressTimelineScreen()
      },
      {
        'label': lp.translate('Lifestyle', 'نمط الحياة'),
        'icon': Icons.nightlight_outlined,
        'screen': const LifestyleScreen()
      },
      {
        'label': lp.translate('Mental Health', 'الصحة النفسية'),
        'icon': Icons.psychology_outlined,
        'screen': const MentalHealthScreen()
      },
      {
        'label': lp.translate('Passion', 'الشغف'),
        'icon': Icons.favorite_border_rounded,
        'screen': const PassionScreen()
      },
      {
        'label': lp.translate('Soft Skills', 'المهارات الناعمة'),
        'icon': Icons.star_outline_rounded,
        'screen': const SoftSkillsScreen()
      },
      {
        'label': lp.translate('Settings', 'الإعدادات'),
        'icon': Icons.settings_outlined,
        'screen': const SettingsScreen()
      },
    ];

    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: AppTheme.backgroundColor,
      body: Row(
        children: [
          RepaintBoundary(
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeOutCubic,
              width: _isExpanded ? 260 : 80,
              decoration: BoxDecoration(
                color: const Color(0xFF0D1B16).withOpacity(0.95),
                border: Border(
                    right: BorderSide(color: Colors.white.withOpacity(0.1))),
              ),
              child: _buildSidebar(menuItems),
            ),
          ),
          Expanded(
            child: RepaintBoundary(
              child: Column(
                children: [
                  _buildGlobalHeader(),
                  Expanded(
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 200),
                      switchInCurve: Curves.easeOutCubic,
                      switchOutCurve: Curves.easeInCubic,
                      layoutBuilder: (currentChild, previousChildren) => Stack(
                        children: [
                          ...previousChildren,
                          if (currentChild != null) currentChild,
                        ],
                      ),
                      child: KeyedSubtree(
                        key: ValueKey<int>(_currentIndex),
                        child: menuItems[_currentIndex]['screen'],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGlobalHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.02),
        border:
            Border(bottom: BorderSide(color: Colors.white.withOpacity(0.05))),
      ),
      child: SafeArea(
        bottom: false,
        child: SizedBox(
          height:
              48, // Fixed height to ensure vertical alignment with sidebar toggle
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Center(
                child: Text(
                  'StudoraX',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 1.4,
                    color: Colors.white,
                    shadows: [
                      Shadow(
                        color: Color.fromARGB(136, 59, 57, 57),
                        blurRadius: 6,
                        offset: Offset(0, 2),
                      )
                    ],
                  ),
                ),
              ),
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.help_outline, color: Colors.white54),
                    onPressed: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const SupportScreen())),
                  ),
                  const SizedBox(width: 8),
                  CircleAvatar(
                    backgroundColor: AppTheme.accentGreen.withOpacity(0.2),
                    radius: 20, // Explicit size for consistency
                    child: IconButton(
                      icon: const Icon(Icons.person,
                          color: Colors.white, size: 20),
                      onPressed: () => setState(() => _currentIndex = 0),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSidebar(List<Map<String, dynamic>> items) {
    return Column(
      children: [
        SafeArea(
          bottom: false,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 14),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeOutCubic,
              height: _isExpanded ? 120 : 48,
              child: _isExpanded
                  ? Stack(
                      alignment: Alignment.center,
                      children: [
                        // Toggle - Fixed on the far left
                        Positioned(
                          top: -3,
                          left: 95,
                          child: SizedBox(
                            height: 48,
                            child: IconButton(
                              icon: const Icon(
                                Icons.menu_open_rounded,
                                color: AppTheme.softMint,
                              ),
                              onPressed: () =>
                                  setState(() => _isExpanded = false),
                            ),
                          ),
                        ),
                        // Prominent Centered Logo - Only shown when expanded
                        Padding(
                          padding: const EdgeInsets.only(top: 10, right: 50),
                          child: Image.asset(
                            'assets/images/logo4.png',
                            height: 250,
                            fit: BoxFit.contain,
                            filterQuality: FilterQuality.high,
                            isAntiAlias: true,
                          ),
                        ),
                      ],
                    )
                  : Padding(
                      padding: const EdgeInsets.only(left: 14),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: IconButton(
                          icon: const Icon(
                            Icons.menu_rounded,
                            color: AppTheme.softMint,
                          ),
                          onPressed: () => setState(() => _isExpanded = true),
                        ),
                      ),
                    ),
            ),
          ),
        ),
        const SizedBox(height: 4),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            itemCount: items.length,
            itemBuilder: (context, index) {
              if (!_visibleIndices.contains(index))
                return const SizedBox.shrink();
              final item = items[index];
              final bool isSelected = _currentIndex == index;

              return Padding(
                padding: const EdgeInsets.only(bottom: 4.0),
                child: Tooltip(
                  message: _isExpanded ? "" : item['label'],
                  child: InkWell(
                    onTap: () => setState(() => _currentIndex = index),
                    borderRadius: BorderRadius.circular(12),
                    splashColor: Colors.white.withOpacity(0.1),
                    highlightColor: Colors.white.withOpacity(0.05),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 150),
                      padding: EdgeInsets.symmetric(
                          horizontal: _isExpanded ? 16 : 0, vertical: 12),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? Colors.white.withOpacity(0.1)
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        mainAxisAlignment: _isExpanded
                            ? MainAxisAlignment.start
                            : MainAxisAlignment.center,
                        children: [
                          Icon(
                            item['icon'],
                            color: isSelected
                                ? Colors.white
                                : Colors.white.withOpacity(0.5),
                            size: 22,
                          ),
                          if (_isExpanded) ...[
                            const SizedBox(width: 16),
                            Flexible(
                              child: Text(
                                item['label'],
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  color: isSelected
                                      ? Colors.white
                                      : Colors.white.withOpacity(0.5),
                                  fontWeight: isSelected
                                      ? FontWeight.bold
                                      : FontWeight.normal,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        if (_isExpanded)
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                InkWell(
                  onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const SupportScreen())),
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 12),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.05),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Row(
                      children: [
                        Icon(Icons.help_center_outlined,
                            color: Colors.white70, size: 20),
                        SizedBox(width: 12),
                        Text('Support',
                            style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w500)),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'StudoraX v. 2.2.0',
                  style: TextStyle(color: Colors.white24, fontSize: 10),
                ),
                const SizedBox(height: 10),
              ],
            ),
          )
        else
          IconButton(
            icon: const Icon(Icons.help_center_outlined,
                color: Colors.white24, size: 20),
            onPressed: () {},
          ),
        const SizedBox(height: 10),
      ],
    );
  }
}
