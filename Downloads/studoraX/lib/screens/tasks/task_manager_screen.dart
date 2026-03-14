import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';
import '../../providers/study_provider.dart';
import '../../theme/app_theme.dart';
import '../../widgets/custom_widgets.dart';

class TaskManagerScreen extends StatelessWidget {
  const TaskManagerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final studyProvider = Provider.of<StudyProvider>(context);
    final aiTasks = studyProvider.tasks.where((t) => t.isAiGenerated).toList();

    return FoggyBackground(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FadeInDown(
              child: const Text('AI Weekly To-Do List',
                  style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.white)),
            ),
            const SizedBox(height: 32),
            if (aiTasks.isEmpty)
              Center(
                  child: Text(
                      "No AI recommendations yet. Complete your profile forms to get started!",
                      style: TextStyle(color: Colors.white.withOpacity(0.5)))),
            ...aiTasks.map((task) => FadeInUp(
                  child: _buildTaskCard(context, task),
                )),
          ],
        ),
      ),
    );
  }

  Widget _buildTaskCard(BuildContext context, StudyTask task) {
    final isCompleted = task.isCompleted;
    final provider = Provider.of<StudyProvider>(context, listen: false);

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: AppTheme.glassCardDecoration,
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Checkbox(
                value: isCompleted,
                onChanged: (val) {
                  provider.toggleTask(task.id);
                },
                activeColor: AppTheme.softMint,
                checkColor: AppTheme.darkGreen,
                side: BorderSide(color: Colors.white.withOpacity(0.5)),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(task.description,
                        style: TextStyle(
                            color: isCompleted
                                ? Colors.white.withOpacity(0.5)
                                : Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            decoration: isCompleted
                                ? TextDecoration.lineThrough
                                : null)),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                              color: Colors.blueAccent.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(8)),
                          child: Text(task.subject,
                              style: const TextStyle(
                                  color: Colors.blueAccent,
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold)),
                        ),
                        const SizedBox(width: 8),
                        Row(
                          children: [
                            FaIcon(FontAwesomeIcons.clock,
                                size: 12, color: Colors.white.withOpacity(0.5)),
                            const SizedBox(width: 4),
                            Text(task.timeEstimate,
                                style: TextStyle(
                                    color: Colors.white.withOpacity(0.7),
                                    fontSize: 12)),
                          ],
                        )
                      ],
                    )
                  ],
                ),
              )
            ],
          ),
          const SizedBox(height: 16),
          const Divider(color: Colors.white10),
          const SizedBox(height: 12),
          Row(
            children: [
              Text('Priority:',
                  style: TextStyle(
                      color: Colors.white.withOpacity(0.3),
                      fontSize: 10,
                      fontWeight: FontWeight.bold)),
              const SizedBox(width: 12),
              ...['High', 'Medium', 'Low'].map((p) {
                final String pLabel = '$p Priority';
                final bool isSelected = task.priority == pLabel;
                final Color pColor = p == 'High'
                    ? AppTheme.statusRed
                    : (p == 'Medium'
                        ? AppTheme.statusOrange
                        : AppTheme.softMint);

                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: GestureDetector(
                    onTap: () => provider.updateTaskPriority(task.id, pLabel),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? pColor.withOpacity(0.2)
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(6),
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
                              : Colors.white.withOpacity(0.3),
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                );
              }),
            ],
          ),
        ],
      ),
    );
  }
}
