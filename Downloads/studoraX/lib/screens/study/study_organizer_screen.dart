import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';
import 'package:provider/provider.dart';
import '../../providers/study_provider.dart';
import '../../theme/app_theme.dart';
import '../../widgets/custom_widgets.dart';

class StudyOrganizerScreen extends StatelessWidget {
  const StudyOrganizerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final studyProvider = Provider.of<StudyProvider>(context);
    final subjects = studyProvider.subjects;
    final topics = studyProvider.topics;
    final tasks = studyProvider.tasks;

    return FoggyBackground(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FadeInDown(
              child: const Text('Study Organizer',
                  style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.white)),
            ),
            const SizedBox(height: 32),
            ...subjects.asMap().entries.map((entry) {
              int idx = entry.key;
              var subject = entry.value;
              var subjectTopics =
                  topics.where((t) => t.subjectId == subject.id).toList();
              var subjectTopicIds = subjectTopics.map((t) => t.id).toList();
              var subjectTasks = tasks
                  .where((t) => subjectTopicIds.contains(t.topicId))
                  .toList();

              double progress = 0;
              if (subjectTasks.isNotEmpty) {
                progress = subjectTasks.where((t) => t.isCompleted).length /
                    subjectTasks.length;
              }

              return FadeInUp(
                delay: Duration(milliseconds: idx * 200),
                child: Column(
                  children: [
                    _buildSubjectCard(
                      context,
                      subject.id,
                      subject.name,
                      subjectTopics.map((t) => t.name).join(', '),
                      progress,
                      subject.color,
                      subject.weeklyGoal,
                      studyProvider.scheduleSubjectIds.contains(subject.id),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 24.0),
                      child: ElevatedButton.icon(
                        onPressed: () =>
                            _showAddSessionDialog(context, studyProvider),
                        icon: const Icon(Icons.calendar_month, size: 18),
                        label: const Text('Schedule Study Session'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: subject.color.withOpacity(0.2),
                          foregroundColor: Colors.white,
                          side:
                              BorderSide(color: subject.color.withOpacity(0.5)),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }),
            const SizedBox(height: 24),
            FadeInUp(
              delay: const Duration(milliseconds: 600),
              child: ElevatedButton.icon(
                onPressed: () => _showAddSubjectDialog(context, studyProvider),
                icon: const Icon(Icons.add),
                label: const Text('Add Subject'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primaryGreen,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ),
            const SizedBox(height: 40),
            const SizedBox(height: 40),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                FadeInUp(
                  delay: const Duration(milliseconds: 800),
                  child: const Text('Custom Study Planner',
                      style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.white)),
                ),
                Row(
                  children: [
                    ElevatedButton.icon(
                      onPressed: () =>
                          _showAddSessionDialog(context, studyProvider),
                      icon: const Icon(Icons.add_task, size: 18),
                      label: const Text('Add Item'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.softMint.withOpacity(0.1),
                        foregroundColor: AppTheme.softMint,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)),
                      ),
                    ),
                    const SizedBox(width: 8),
                    ElevatedButton.icon(
                      onPressed: () =>
                          _showAddColumnDialog(context, studyProvider),
                      icon: const Icon(Icons.view_column_rounded, size: 18),
                      label: const Text('Add Column'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white.withOpacity(0.1),
                        foregroundColor: AppTheme.softMint,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 16),
            FadeInUp(
              delay: const Duration(milliseconds: 1000),
              child: _buildScheduleTable(context, subjects, topics,
                  studyProvider.plannerColumns, studyProvider.sessions),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildSubjectCard(
      BuildContext context,
      String id,
      String title,
      String topics,
      double progress,
      Color priorityColor,
      String weeklyGoal,
      bool isVisibleInSchedule) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(24),
      decoration: AppTheme.glassCardDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                  child: Text(title,
                      style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.white))),
              Row(
                children: [
                  Tooltip(
                    message: 'Toggle Schedule Column',
                    child: IconButton(
                      icon: Icon(
                        isVisibleInSchedule
                            ? Icons.view_column_rounded
                            : Icons.view_column_outlined,
                        color: isVisibleInSchedule
                            ? AppTheme.softMint
                            : Colors.white24,
                      ),
                      onPressed: () =>
                          Provider.of<StudyProvider>(context, listen: false)
                              .toggleScheduleSubject(id),
                    ),
                  ),
                  const SizedBox(width: 8),
                  PopupMenuButton<Color>(
                    tooltip: 'Set Priority',
                    icon: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: priorityColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(20),
                        border:
                            Border.all(color: priorityColor.withOpacity(0.5)),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.priority_high,
                              color: priorityColor, size: 14),
                          const SizedBox(width: 4),
                          Text('Priority',
                              style: TextStyle(
                                  color: priorityColor,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12)),
                        ],
                      ),
                    ),
                    color: AppTheme.darkGreen,
                    onSelected: (color) {
                      Provider.of<StudyProvider>(context, listen: false)
                          .updateSubjectPriority(id, color);
                    },
                    itemBuilder: (context) => [
                      const PopupMenuItem(
                          value: AppTheme.statusRed,
                          child: Text('High Priority',
                              style: TextStyle(
                                  color: AppTheme.statusRed,
                                  fontWeight: FontWeight.bold))),
                      const PopupMenuItem(
                          value: AppTheme.statusOrange,
                          child: Text('Medium Priority',
                              style: TextStyle(
                                  color: AppTheme.statusOrange,
                                  fontWeight: FontWeight.bold))),
                      const PopupMenuItem(
                          value: AppTheme.softMint,
                          child: Text('Low Priority',
                              style: TextStyle(
                                  color: AppTheme.softMint,
                                  fontWeight: FontWeight.bold))),
                    ],
                  ),
                  const SizedBox(width: 8),
                  IconButton(
                    icon: const Icon(Icons.delete_outline,
                        color: Colors.redAccent, size: 20),
                    onPressed: () {
                      Provider.of<StudyProvider>(context, listen: false)
                          .deleteSubject(id);
                    },
                  )
                ],
              )
            ],
          ),
          const SizedBox(height: 16),
          const Text('Main Topics:',
              style: TextStyle(
                  color: AppTheme.softMint,
                  fontWeight: FontWeight.bold,
                  fontSize: 14)),
          const SizedBox(height: 8),
          Text(topics,
              style: TextStyle(
                  color: Colors.white.withOpacity(0.7), fontSize: 14)),
          const SizedBox(height: 16),
          _buildLinkedMaterialsSection(context, title),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Weekly Goal: $weeklyGoal',
                  style: TextStyle(
                      color: Colors.white.withOpacity(0.9),
                      fontWeight: FontWeight.w600)),
              Text('${(progress * 100).toInt()}% Mastered',
                  style: const TextStyle(
                      color: AppTheme.softMint, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 12),
          LinearPercentIndicator(
            lineHeight: 10.0,
            percent: progress,
            progressColor: AppTheme.softMint,
            backgroundColor: Colors.white.withOpacity(0.05),
            barRadius: const Radius.circular(10),
            padding: EdgeInsets.zero,
            animation: true,
            animationDuration: 1000,
          ),
        ],
      ),
    );
  }

  Widget _buildLinkedMaterialsSection(
      BuildContext context, String subjectName) {
    final provider = Provider.of<StudyProvider>(context);
    final relatedMaterials =
        provider.materials.where((m) => m.subject == subjectName).toList();

    if (relatedMaterials.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Linked Files & Materials:',
            style: TextStyle(
                color: AppTheme.softMint,
                fontWeight: FontWeight.bold,
                fontSize: 13)),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: relatedMaterials
              .map((m) => Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.05),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.white.withOpacity(0.1)),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.description_outlined,
                            size: 14, color: m.iconColor),
                        const SizedBox(width: 6),
                        Text(m.fileName,
                            style: const TextStyle(
                                color: Colors.white, fontSize: 12)),
                      ],
                    ),
                  ))
              .toList(),
        ),
      ],
    );
  }

  void _showAddSessionDialog(BuildContext context, StudyProvider provider) {
    final nameController = TextEditingController();
    final timeController = TextEditingController(text: '10:00 AM');
    final durationController = TextEditingController(text: '1.5 hours');

    String? selectedTopicId;
    String? selectedSubjectId;
    bool isManualEntry = false;

    final subjectItems = provider.subjects
        .map((s) => DropdownMenuItem(
            value: s.id,
            child: Text(s.name, style: const TextStyle(color: Colors.white))))
        .toList();
    String? selectedMaterialId;

    String selectedColumnId = provider.plannerColumns.first.id;
    String selectedDay = 'Monday';
    String selectedPriority = 'Medium Priority';

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          backgroundColor: AppTheme.darkGreen,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
              side: const BorderSide(color: AppTheme.softMint)),
          title: const Text('Add to Custom Planner',
              style:
                  TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                DropdownButtonFormField<String>(
                  initialValue: selectedColumnId,
                  dropdownColor: AppTheme.darkGreen,
                  decoration: InputDecoration(
                      labelText: 'Assign to Column',
                      labelStyle:
                          TextStyle(color: Colors.white.withOpacity(0.5))),
                  items: provider.plannerColumns
                      .map((c) => DropdownMenuItem(
                          value: c.id,
                          child: Text(c.name,
                              style: const TextStyle(color: Colors.white))))
                      .toList(),
                  onChanged: (val) =>
                      setDialogState(() => selectedColumnId = val!),
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Manual Entry',
                        style: TextStyle(color: Colors.white70, fontSize: 12)),
                    Switch(
                      value: isManualEntry,
                      onChanged: (v) => setDialogState(() => isManualEntry = v),
                      activeThumbColor: AppTheme.softMint,
                    ),
                  ],
                ),
                if (!isManualEntry) ...[
                  DropdownButtonFormField<String>(
                    initialValue: selectedSubjectId,
                    dropdownColor: AppTheme.darkGreen,
                    decoration: InputDecoration(
                        labelText: 'Select Subject',
                        labelStyle:
                            TextStyle(color: Colors.white.withOpacity(0.5))),
                    items: subjectItems,
                    onChanged: (val) {
                      setDialogState(() {
                        selectedSubjectId = val;
                        selectedTopicId = provider.topics
                                .where((t) => t.subjectId == val)
                                .isNotEmpty
                            ? provider.topics
                                .firstWhere((t) => t.subjectId == val)
                                .id
                            : null;
                      });
                    },
                  ),
                  if (selectedSubjectId != null) ...[
                    DropdownButtonFormField<String>(
                      initialValue: selectedTopicId,
                      dropdownColor: AppTheme.darkGreen,
                      decoration: InputDecoration(
                          labelText: 'Select Topic',
                          labelStyle:
                              TextStyle(color: Colors.white.withOpacity(0.5))),
                      items: provider.topics
                          .where((t) => t.subjectId == selectedSubjectId)
                          .map((t) => DropdownMenuItem(
                              value: t.id,
                              child: Text(t.name,
                                  style: const TextStyle(color: Colors.white))))
                          .toList(),
                      onChanged: (val) =>
                          setDialogState(() => selectedTopicId = val),
                    ),
                    const SizedBox(height: 16),
                    DropdownButtonFormField<String>(
                      initialValue: selectedMaterialId,
                      dropdownColor: AppTheme.darkGreen,
                      decoration: InputDecoration(
                          labelText: 'Link Material (Optional)',
                          labelStyle:
                              TextStyle(color: Colors.white.withOpacity(0.5))),
                      items: [
                        const DropdownMenuItem(
                            value: null,
                            child: Text('No File Attached',
                                style: TextStyle(color: Colors.grey))),
                        ...provider.materials
                            .where((m) =>
                                m.subject ==
                                provider.subjects
                                    .firstWhere(
                                        (s) => s.id == selectedSubjectId)
                                    .name)
                            .map((m) => DropdownMenuItem(
                                value: m.id,
                                child: Text(m.fileName,
                                    style:
                                        const TextStyle(color: Colors.white)))),
                      ],
                      onChanged: (val) =>
                          setDialogState(() => selectedMaterialId = val),
                    ),
                  ],
                ] else ...[
                  TextField(
                    controller: nameController,
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                        labelText: 'Subject/Topic Name',
                        labelStyle:
                            TextStyle(color: Colors.white.withOpacity(0.5))),
                  ),
                ],
                const SizedBox(height: 16),
                DropdownButtonFormField<String>(
                  initialValue: selectedDay,
                  dropdownColor: AppTheme.darkGreen,
                  decoration: InputDecoration(
                      labelText: 'Day',
                      labelStyle:
                          TextStyle(color: Colors.white.withOpacity(0.5))),
                  items: [
                    'Monday',
                    'Tuesday',
                    'Wednesday',
                    'Thursday',
                    'Friday',
                    'Saturday',
                    'Sunday'
                  ]
                      .map((d) => DropdownMenuItem(
                          value: d,
                          child: Text(d,
                              style: const TextStyle(color: Colors.white))))
                      .toList(),
                  onChanged: (val) => setDialogState(() => selectedDay = val!),
                ),
                const SizedBox(height: 16),
                const Align(
                    alignment: Alignment.centerLeft,
                    child: Text('Priority',
                        style: TextStyle(color: Colors.white54, fontSize: 12))),
                const SizedBox(height: 8),
                Row(
                  children: ['High', 'Medium', 'Low'].map((p) {
                    final String pLabel = '$p Priority';
                    final bool isSelected = selectedPriority == pLabel;
                    final Color pColor = p == 'High'
                        ? AppTheme.statusRed
                        : (p == 'Medium'
                            ? AppTheme.statusOrange
                            : AppTheme.softMint);

                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: InkWell(
                        onTap: () =>
                            setDialogState(() => selectedPriority = pLabel),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 8),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? pColor.withOpacity(0.2)
                                : Colors.white.withOpacity(0.05),
                            borderRadius: BorderRadius.circular(8),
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
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: timeController,
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                      labelText: 'Time Slot',
                      labelStyle:
                          TextStyle(color: Colors.white.withOpacity(0.5))),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
                onPressed: () => Navigator.pop(context),
                child:
                    const Text('Cancel', style: TextStyle(color: Colors.grey))),
            ElevatedButton(
              onPressed: () {
                if (isManualEntry && nameController.text.isEmpty) return;
                if (!isManualEntry &&
                    (selectedSubjectId == null || selectedTopicId == null))
                  return;

                String finalSubId = selectedSubjectId ?? 'manual';
                String finalTopicId = selectedTopicId ?? 'manual';
                String finalType =
                    isManualEntry ? nameController.text : 'Study';

                provider.addSession(StudyScheduleSession(
                  id: DateTime.now().toString(),
                  subjectId: finalSubId,
                  topicId: finalTopicId,
                  materialId: selectedMaterialId,
                  columnId: selectedColumnId,
                  dayOfWeek: selectedDay,
                  startTime: timeController.text,
                  duration: durationController.text,
                  priority: selectedPriority,
                  type: finalType,
                ));
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.softMint,
                  foregroundColor: AppTheme.darkGreen),
              child: const Text('Add to Planner'),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildScheduleTable(
      BuildContext context,
      List<StudySubject> subjects,
      List<StudyTopic> topics,
      List<StudyPlannerColumn> columns,
      List<StudyScheduleSession> sessions) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: AppTheme.glassCardDecoration,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Column(
          children: [
            Row(
              children: [
                _buildCell('Time Slot', isHeader: true, width: 100),
                ...columns.map((col) => Container(
                      width: 150,
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                              child: _buildCell(col.name,
                                  isHeader: true, width: 110)),
                          IconButton(
                            icon: const Icon(Icons.close,
                                size: 14, color: Colors.redAccent),
                            onPressed: () => Provider.of<StudyProvider>(context,
                                    listen: false)
                                .deletePlannerColumn(col.id),
                            padding: EdgeInsets.zero,
                            constraints: const BoxConstraints(),
                          )
                        ],
                      ),
                    )),
              ],
            ),
            const Divider(color: Colors.white10),
            ...['Morning', 'Afternoon', 'Evening', 'Late Night']
                .map((timeSlot) {
              return Row(
                children: [
                  _buildCell(timeSlot,
                      width: 100, color: AppTheme.softMint.withOpacity(0.7)),
                  ...columns.map((col) {
                    final columnSessions = sessions
                        .where((s) =>
                            s.columnId == col.id &&
                            _getTimeSlot(s.startTime) == timeSlot)
                        .toList();

                    if (columnSessions.isEmpty)
                      return _buildCell('-', width: 150);

                    return Container(
                      width: 150,
                      padding: const EdgeInsets.all(4),
                      child: Column(
                        children: columnSessions.map((session) {
                          final bool isManual = session.subjectId == 'manual';
                          final String subjName = isManual
                              ? session.type
                              : subjects
                                  .firstWhere((s) => s.id == session.subjectId)
                                  .name;
                          final String topName = isManual
                              ? ''
                              : topics
                                  .firstWhere((t) => t.id == session.topicId)
                                  .name;
                          final Color displayColor = isManual
                              ? AppTheme.softMint
                              : subjects
                                  .firstWhere((s) => s.id == session.subjectId)
                                  .color;

                          return GestureDetector(
                            onLongPress: () {
                              _showDeleteSessionDialog(context, session.id);
                            },
                            child: Container(
                              margin: const EdgeInsets.only(bottom: 4),
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: displayColor.withOpacity(0.15),
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                    color: displayColor.withOpacity(0.3)),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(subjName,
                                      style: TextStyle(
                                          color: displayColor,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 11)),
                                  if (topName.isNotEmpty)
                                    Text(topName,
                                        style: const TextStyle(
                                            color: Colors.white, fontSize: 10),
                                        overflow: TextOverflow.ellipsis),
                                  Text(
                                      '${session.dayOfWeek} @ ${session.startTime}',
                                      style: TextStyle(
                                          color: Colors.white.withOpacity(0.5),
                                          fontSize: 9)),
                                ],
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    );
                  }),
                ],
              );
            }),
          ],
        ),
      ),
    );
  }

  String _getTimeSlot(String timeStr) {
    final lower = timeStr.toLowerCase();
    if (lower.contains('am')) {
      int hour = int.tryParse(timeStr.split(':')[0]) ?? 8;
      if (hour >= 5 && hour < 12) return 'Morning';
      return 'Late Night';
    } else {
      int hour = int.tryParse(timeStr.split(':')[0]) ?? 1;
      if (hour == 12 || (hour >= 1 && hour < 5)) return 'Afternoon';
      if (hour >= 5 && hour < 9) return 'Evening';
      return 'Late Night';
    }
  }

  void _showDeleteSessionDialog(BuildContext context, String sessionId) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.darkGreen,
        title: const Text('Delete Session?',
            style: TextStyle(color: Colors.white)),
        content: const Text(
            'Are you sure you want to remove this study session?',
            style: TextStyle(color: Colors.white70)),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child:
                  const Text('Cancel', style: TextStyle(color: Colors.grey))),
          ElevatedButton(
            onPressed: () {
              Provider.of<StudyProvider>(context, listen: false)
                  .deleteSession(sessionId);
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  void _showAddColumnDialog(BuildContext context, StudyProvider provider) {
    final nameController = TextEditingController();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.darkGreen,
        title: const Text('New Planning Column',
            style: TextStyle(color: Colors.white)),
        content: TextField(
          controller: nameController,
          style: const TextStyle(color: Colors.white),
          decoration: InputDecoration(
            labelText: 'Column Name (e.g. Deep Work)',
            labelStyle: TextStyle(color: Colors.white.withOpacity(0.5)),
          ),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child:
                  const Text('Cancel', style: TextStyle(color: Colors.grey))),
          ElevatedButton(
            onPressed: () {
              if (nameController.text.isNotEmpty) {
                provider.addPlannerColumn(nameController.text);
                Navigator.pop(context);
              }
            },
            style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.softMint,
                foregroundColor: AppTheme.darkGreen),
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }

  void _showAddSubjectDialog(BuildContext context, StudyProvider provider) {
    final nameController = TextEditingController();
    Color selectedColor = Colors.purpleAccent;

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          backgroundColor: AppTheme.darkGreen,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
              side: BorderSide(color: AppTheme.softMint.withOpacity(0.3))),
          title: const Text('Add Study Subject',
              style:
                  TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameController,
                  onChanged: (_) => setDialogState(() {}),
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    labelText: 'Subject Name',
                    labelStyle: TextStyle(color: Colors.white.withOpacity(0.5)),
                    filled: true,
                    fillColor: Colors.white.withOpacity(0.05),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                ),
                const SizedBox(height: 16),
                const Text('Detected Materials:',
                    style: TextStyle(
                        color: AppTheme.softMint,
                        fontSize: 12,
                        fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                ...provider.materials
                    .where((m) =>
                        m.subject
                            .toLowerCase()
                            .contains(nameController.text.toLowerCase()) &&
                        nameController.text.isNotEmpty)
                    .map((m) => Padding(
                          padding: const EdgeInsets.only(bottom: 4.0),
                          child: Row(
                            children: [
                              const Icon(Icons.check_circle,
                                  color: AppTheme.softMint, size: 14),
                              const SizedBox(width: 8),
                              Expanded(
                                  child: Text(m.fileName,
                                      style: const TextStyle(
                                          color: Colors.white70,
                                          fontSize: 12))),
                            ],
                          ),
                        )),
                if (provider.materials
                    .where((m) =>
                        m.subject
                            .toLowerCase()
                            .contains(nameController.text.toLowerCase()) &&
                        nameController.text.isNotEmpty)
                    .isEmpty)
                  const Text('No local materials found for this subject.',
                      style: TextStyle(color: Colors.grey, fontSize: 10)),
                const SizedBox(height: 16),
                Row(
                  children: [
                    const Text('Theme:',
                        style: TextStyle(color: Colors.white70)),
                    const SizedBox(width: 12),
                    ...[
                      Colors.purpleAccent,
                      Colors.orangeAccent,
                      Colors.blueAccent,
                      AppTheme.softMint
                    ].map((c) => GestureDetector(
                          onTap: () => setDialogState(() => selectedColor = c),
                          child: Container(
                            margin: const EdgeInsets.only(right: 8),
                            width: 24,
                            height: 24,
                            decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: c,
                                border: Border.all(
                                    color: selectedColor == c
                                        ? Colors.white
                                        : Colors.transparent,
                                    width: 2)),
                          ),
                        )),
                  ],
                )
              ],
            ),
          ),
          actions: [
            TextButton(
                onPressed: () => Navigator.pop(context),
                child:
                    const Text('Cancel', style: TextStyle(color: Colors.grey))),
            ElevatedButton(
              onPressed: () {
                if (nameController.text.isNotEmpty) {
                  final newId = 's${DateTime.now().millisecondsSinceEpoch}';
                  provider.addSubject(StudySubject(
                    id: newId,
                    name: nameController.text,
                    color: selectedColor,
                    weeklyGoal: '5 hours',
                  ));
                  // Create a default topic if materials were found
                  provider.addTopic(StudyTopic(
                    id: 't_${DateTime.now().millisecondsSinceEpoch}',
                    subjectId: newId,
                    name: 'General Concepts',
                  ));
                  Navigator.pop(context);
                }
              },
              style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.softMint,
                  foregroundColor: AppTheme.darkGreen),
              child: const Text('Add Subject'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCell(String text,
      {bool isHeader = false, double width = 100, Color? color}) {
    return Container(
      width: width,
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      child: Text(
        text,
        style: TextStyle(
          color: color ?? (isHeader ? AppTheme.softMint : Colors.white),
          fontWeight: isHeader ? FontWeight.bold : FontWeight.normal,
          fontSize: isHeader ? 14 : 13,
        ),
        overflow: TextOverflow.ellipsis,
      ),
    );
  }
}
