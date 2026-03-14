import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import 'package:provider/provider.dart';
import '../../providers/study_provider.dart';
import '../../theme/app_theme.dart';
import '../../widgets/custom_widgets.dart';

class RecommendationsScreen extends StatelessWidget {
  const RecommendationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return FoggyBackground(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FadeInDown(
              child: const Text('AI Personal Recommendations',
                  style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.white)),
            ),
            const SizedBox(height: 8),
            FadeInDown(
              delay: const Duration(milliseconds: 100),
              child: Text(
                  'Tailored suggestions based on your unique student profile.',
                  style: TextStyle(
                      color: Colors.white.withOpacity(0.6), fontSize: 16)),
            ),
            const SizedBox(height: 32),
            _buildRecSection('Lifestyle & Habits', [
              const RecommendationCard(
                title: 'Improve Sleep Schedule',
                description:
                    'Your sleep data shows you sleep at 2 AM. Adjusting to 11 PM will improve your Morning Focus by 30%.',
                priority: 'High',
                category: 'Lifestyle',
                icon: Icons.airline_seat_flat_angled,
                color: AppTheme.statusOrange,
              ),
              const RecommendationCard(
                title: 'Hydration & Focus',
                description:
                    'Dehydration causes mental fatigue. Increase water intake during your study sessions.',
                priority: 'Low',
                category: 'Lifestyle',
                icon: Icons.water_drop_outlined,
                color: Colors.blueAccent,
              ),
            ]),
            _buildRecSection('Academic Strategy', [
              const RecommendationCard(
                title: 'Study Intervals (Pomodoro)',
                description:
                    'Your study sessions last 3 hours without breaks. Implement a 10-minute break every hour.',
                priority: 'Medium',
                category: 'Productivity',
                icon: Icons.timer_outlined,
                color: AppTheme.softMint,
              ),
              const RecommendationCard(
                title: 'Active Recall: Calculus',
                description:
                    'Instead of re-reading notes, try solving 3 practice problems from Chapter 4 today.',
                priority: 'High',
                subject: 'Mathematics',
                category: 'Study',
                icon: Icons.auto_stories_outlined,
                color: AppTheme.statusRed,
              ),
            ]),
            _buildRecSection('Mental Health', [
              const RecommendationCard(
                title: 'Mindfulness Break',
                description:
                    'Your stress levels peaked yesterday. A 5-minute meditation block is recommended.',
                priority: 'Medium',
                category: 'Mental Health',
                icon: Icons.self_improvement_outlined,
                color: Colors.purpleAccent,
              ),
            ]),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildRecSection(String title, List<Widget> cards) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 16.0),
          child: Text(title,
              style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.softMint)),
        ),
        ...cards,
        const SizedBox(height: 16),
      ],
    );
  }
}

class RecommendationCard extends StatefulWidget {
  final String title;
  final String description;
  final String priority;
  final String? subject;
  final String category;
  final IconData icon;
  final Color color;

  const RecommendationCard({
    super.key,
    required this.title,
    required this.description,
    required this.priority,
    this.subject,
    required this.category,
    required this.icon,
    required this.color,
  });

  @override
  State<RecommendationCard> createState() => _RecommendationCardState();
}

class _RecommendationCardState extends State<RecommendationCard> {
  late String _studentPriority;

  @override
  void initState() {
    super.initState();
    _studentPriority = widget.priority;
  }

  @override
  Widget build(BuildContext context) {
    final Color aiPriorityColor = widget.priority == 'High'
        ? AppTheme.statusRed
        : (widget.priority == 'Medium'
            ? AppTheme.statusOrange
            : AppTheme.softMint);
    return FadeInUp(
      child: Container(
        margin: const EdgeInsets.only(bottom: 20),
        padding: const EdgeInsets.all(24),
        decoration: AppTheme.glassCardDecoration,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                      color: widget.color.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(15)),
                  child: Icon(widget.icon, color: widget.color, size: 28),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(widget.category,
                              style: TextStyle(
                                  color: widget.color.withOpacity(0.8),
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 1.2)),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text('AI SUGGESTED',
                                  style: TextStyle(
                                      color: Colors.white.withOpacity(0.3),
                                      fontSize: 8,
                                      fontWeight: FontWeight.bold)),
                              const SizedBox(height: 2),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 4),
                                decoration: BoxDecoration(
                                    color: aiPriorityColor.withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(8),
                                    border: Border.all(
                                        color:
                                            aiPriorityColor.withOpacity(0.3))),
                                child: Text(widget.priority,
                                    style: TextStyle(
                                        color: aiPriorityColor,
                                        fontSize: 10,
                                        fontWeight: FontWeight.bold)),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(widget.title,
                          style: const TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(widget.description,
                style: TextStyle(
                    color: Colors.white.withOpacity(0.7),
                    fontSize: 14,
                    height: 1.6)),
            if (widget.subject != null) ...[
              const SizedBox(height: 12),
              Row(
                children: [
                  const Icon(Icons.bookmark_outline,
                      size: 14, color: AppTheme.softMint),
                  const SizedBox(width: 4),
                  Text('Related Subject: ${widget.subject}',
                      style: const TextStyle(
                          color: AppTheme.softMint,
                          fontSize: 12,
                          fontWeight: FontWeight.bold)),
                ],
              ),
            ],
            const SizedBox(height: 24),

            // Student Priority Selector
            const Text('Manual Priority Override:',
                style: TextStyle(
                    color: Colors.white54,
                    fontSize: 12,
                    fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Row(
              children: ['High', 'Medium', 'Low'].map((p) {
                final isSelected = _studentPriority == p;
                final Color pColor = p == 'High'
                    ? AppTheme.statusRed
                    : (p == 'Medium'
                        ? AppTheme.statusOrange
                        : AppTheme.softMint);

                return Padding(
                  padding: const EdgeInsets.only(right: 12),
                  child: InkWell(
                    onTap: () => setState(() => _studentPriority = p),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? pColor.withOpacity(0.2)
                            : Colors.white.withOpacity(0.05),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                            color: isSelected
                                ? pColor
                                : Colors.white.withOpacity(0.1)),
                      ),
                      child: Text(
                        p,
                        style: TextStyle(
                          color: isSelected
                              ? pColor
                              : Colors.white.withOpacity(0.5),
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),

            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  final studyProvider =
                      Provider.of<StudyProvider>(context, listen: false);
                  studyProvider.addTask(StudyTask(
                    id: DateTime.now().toString(),
                    topicId: 't1',
                    description: widget.title,
                    priority: _studentPriority.contains('Priority')
                        ? _studentPriority
                        : '$_studentPriority Priority',
                    subject: widget.subject ?? 'General',
                    timeEstimate: '30 mins',
                    isCompleted: false,
                    isAiGenerated: true,
                  ));

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Row(
                        children: [
                          const Icon(Icons.check_circle_outline,
                              color: Colors.white),
                          const SizedBox(width: 12),
                          Expanded(
                              child: Text(
                                  'Recommendation "${widget.title}" added with $_studentPriority priority!')),
                        ],
                      ),
                      backgroundColor: AppTheme.primaryGreen,
                      behavior: SnackBarBehavior.floating,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10)),
                    ),
                  );
                },
                icon: const Icon(Icons.add_task_rounded, size: 18),
                label: const Text('Add to Task Manager',
                    style: TextStyle(fontWeight: FontWeight.bold)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.softMint.withOpacity(0.1),
                  foregroundColor: AppTheme.softMint,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                      side: const BorderSide(
                          color: AppTheme.softMint, width: 0.5)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
