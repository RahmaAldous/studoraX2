import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';
import 'package:file_picker/file_picker.dart';
import '../../providers/study_provider.dart';
import '../../theme/app_theme.dart';
import '../../widgets/custom_widgets.dart';

class CourseMaterialsScreen extends StatefulWidget {
  const CourseMaterialsScreen({super.key});

  @override
  State<CourseMaterialsScreen> createState() => _CourseMaterialsScreenState();
}

class _CourseMaterialsScreenState extends State<CourseMaterialsScreen> {
  final TextEditingController _fileNameController = TextEditingController();
  final TextEditingController _newSubjectController = TextEditingController();
  final TextEditingController _newTopicController = TextEditingController();
  String? _selectedSubjectId;
  String? _selectedTopicId;
  bool _isCreatingNewSubject = false;
  bool _isCreatingNewTopic = false;

  void _showUploadDialog(BuildContext context, StudyProvider provider,
      {PlatformFile? pickedFile}) {
    if (pickedFile != null) {
      _fileNameController.text = pickedFile.name;
    } else {
      _fileNameController.clear();
    }
    _newSubjectController.clear();
    _newTopicController.clear();
    _isCreatingNewSubject = provider.subjects.isEmpty;
    _isCreatingNewTopic = false;
    _selectedSubjectId =
        provider.subjects.isNotEmpty ? provider.subjects.first.id : null;
    _selectedTopicId = provider.topics
            .where((t) => t.subjectId == _selectedSubjectId)
            .isNotEmpty
        ? provider.topics
            .firstWhere((t) => t.subjectId == _selectedSubjectId)
            .id
        : null;

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          backgroundColor: AppTheme.darkGreen,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
              side: BorderSide(color: AppTheme.softMint.withOpacity(0.3))),
          title: const Text('Upload Material',
              style:
                  TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: _fileNameController,
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    labelText: 'File Name',
                    labelStyle: TextStyle(color: Colors.white.withOpacity(0.5)),
                    filled: true,
                    fillColor: Colors.white.withOpacity(0.05),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                ),
                const SizedBox(height: 16),
                if (!_isCreatingNewSubject && provider.subjects.isNotEmpty) ...[
                  Row(
                    children: [
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          initialValue: _selectedSubjectId,
                          dropdownColor: AppTheme.darkGreen,
                          decoration: InputDecoration(
                            labelText: 'Subject',
                            labelStyle:
                                TextStyle(color: Colors.white.withOpacity(0.5)),
                            filled: true,
                            fillColor: Colors.white.withOpacity(0.05),
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12)),
                          ),
                          items: provider.subjects
                              .map((s) => DropdownMenuItem(
                                  value: s.id,
                                  child: Text(s.name,
                                      style: const TextStyle(
                                          color: Colors.white))))
                              .toList(),
                          onChanged: (val) {
                            setDialogState(() {
                              _selectedSubjectId = val;
                              final filteredTopics = provider.topics
                                  .where((t) => t.subjectId == val)
                                  .toList();
                              _selectedTopicId = filteredTopics.isNotEmpty
                                  ? filteredTopics.first.id
                                  : null;
                            });
                          },
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.add_circle_outline,
                            color: AppTheme.softMint),
                        onPressed: () =>
                            setDialogState(() => _isCreatingNewSubject = true),
                      )
                    ],
                  ),
                ] else ...[
                  TextField(
                    controller: _newSubjectController,
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      labelText: 'Subject Name (Manual Entry)',
                      labelStyle:
                          TextStyle(color: Colors.white.withOpacity(0.5)),
                      filled: true,
                      fillColor: Colors.white.withOpacity(0.05),
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12)),
                      suffixIcon: provider.subjects.isNotEmpty
                          ? IconButton(
                              icon: const Icon(Icons.cancel_outlined,
                                  color: Colors.grey),
                              onPressed: () => setDialogState(
                                  () => _isCreatingNewSubject = false),
                            )
                          : null,
                    ),
                  ),
                ],
                const SizedBox(height: 16),
                if (!_isCreatingNewTopic && !_isCreatingNewSubject) ...[
                  Row(
                    children: [
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          initialValue: _selectedTopicId,
                          dropdownColor: AppTheme.darkGreen,
                          decoration: InputDecoration(
                            labelText: 'Topic',
                            labelStyle:
                                TextStyle(color: Colors.white.withOpacity(0.5)),
                            filled: true,
                            fillColor: Colors.white.withOpacity(0.05),
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12)),
                          ),
                          items: provider.topics
                              .where((t) => t.subjectId == _selectedSubjectId)
                              .map((t) => DropdownMenuItem(
                                  value: t.id,
                                  child: Text(t.name,
                                      style: const TextStyle(
                                          color: Colors.white))))
                              .toList(),
                          onChanged: (val) {
                            setDialogState(() {
                              _selectedTopicId = val;
                            });
                          },
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.add_circle_outline,
                            color: AppTheme.softMint),
                        onPressed: () =>
                            setDialogState(() => _isCreatingNewTopic = true),
                      )
                    ],
                  ),
                ] else ...[
                  TextField(
                    controller: _newTopicController,
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      labelText: 'New Topic Name',
                      labelStyle:
                          TextStyle(color: Colors.white.withOpacity(0.5)),
                      filled: true,
                      fillColor: Colors.white.withOpacity(0.05),
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12)),
                      suffixIcon: !_isCreatingNewSubject
                          ? IconButton(
                              icon: const Icon(Icons.cancel_outlined,
                                  color: Colors.grey),
                              onPressed: () => setDialogState(
                                  () => _isCreatingNewTopic = false),
                            )
                          : null,
                    ),
                  ),
                ],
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
                if (_fileNameController.text.isNotEmpty &&
                    (_selectedSubjectId != null ||
                        _newSubjectController.text.isNotEmpty)) {
                  String subjectId = _selectedSubjectId ?? '';
                  String subjectName = '';
                  String topicId = _selectedTopicId ?? '';
                  String topicName = _newTopicController.text.isNotEmpty
                      ? _newTopicController.text
                      : 'General';
                  Color subjectColor = AppTheme.softMint;

                  if (_isCreatingNewSubject &&
                      _newSubjectController.text.isNotEmpty) {
                    subjectId = 's_${DateTime.now().millisecondsSinceEpoch}';
                    subjectName = _newSubjectController.text;
                    provider.addSubject(StudySubject(
                      id: subjectId,
                      name: subjectName,
                      color: Color(
                          (_newSubjectController.text.length * 0x12345678) |
                              0xFF000000), // Pseudo-random color
                    ));
                  } else if (_selectedSubjectId != null) {
                    final subject = provider.subjects
                        .firstWhere((s) => s.id == _selectedSubjectId);
                    subjectId = subject.id;
                    subjectName = subject.name;
                    subjectColor = subject.color;
                  }

                  if (_isCreatingNewTopic || subjectId != _selectedSubjectId) {
                    topicId = 't_${DateTime.now().millisecondsSinceEpoch}';
                    provider.addTopic(StudyTopic(
                      id: topicId,
                      subjectId: subjectId,
                      name: topicName,
                    ));
                  } else if (!_isCreatingNewTopic && _selectedTopicId != null) {
                    final topic = provider.topics
                        .firstWhere((t) => t.id == _selectedTopicId);
                    topicId = topic.id;
                    topicName = topic.name;
                  }

                  provider.addMaterial(StudyMaterial(
                    id: DateTime.now().toString(),
                    topicId: topicId,
                    fileName: _fileNameController.text,
                    date: 'Oct 28, 2026',
                    subject: subjectName,
                    topic: topicName,
                    icon: FontAwesomeIcons.fileLines,
                    iconColor: subjectColor,
                  ));

                  provider.addTask(StudyTask(
                    id: 'task_${DateTime.now().millisecondsSinceEpoch}',
                    topicId: topicId,
                    description: 'Review: ${_fileNameController.text}',
                    priority: 'Medium Priority',
                    subject: subjectName,
                    timeEstimate: '30 mins',
                  ));

                  Navigator.pop(context);
                }
              },
              style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.softMint,
                  foregroundColor: AppTheme.darkGreen),
              child: const Text('Upload'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final studyProvider = Provider.of<StudyProvider>(context);
    final materials = studyProvider.materials;

    Map<String, List<StudyMaterial>> grouped = {};
    for (var m in materials) {
      if (!grouped.containsKey(m.subject)) {
        grouped[m.subject] = [];
      }
      grouped[m.subject]!.add(m);
    }

    return FoggyBackground(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FadeInDown(
              child: const Text('Course Materials',
                  style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.white)),
            ),
            const SizedBox(height: 32),
            FadeInUp(
              child: Container(
                padding: const EdgeInsets.all(24),
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppTheme.softMint.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                      color: AppTheme.softMint.withOpacity(0.3),
                      style: BorderStyle.solid),
                ),
                child: Column(
                  children: [
                    const FaIcon(FontAwesomeIcons.cloudArrowUp,
                        size: 48, color: AppTheme.softMint),
                    const SizedBox(height: 16),
                    const Text('Upload Study Materials',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    const Text('PDF, Notes, Documents',
                        style: TextStyle(color: Colors.grey, fontSize: 12)),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () async {
                        final result = await FilePicker.platform.pickFiles(
                          type: FileType.custom,
                          allowedExtensions: [
                            'pdf',
                            'doc',
                            'docx',
                            'txt',
                            'notes'
                          ],
                        );
                        if (result != null) {
                          _showUploadDialog(context, studyProvider,
                              pickedFile: result.files.first);
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.softMint,
                        foregroundColor: AppTheme.darkGreen,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                      child: const Text('Select File',
                          style: TextStyle(fontWeight: FontWeight.bold)),
                    )
                  ],
                ),
              ),
            ),
            ...grouped.keys.map((subject) => _buildFileSection(
                subject,
                grouped[subject]!
                    .map((m) => _buildFileCard(context, m))
                    .toList())),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildFileSection(String title, List<Widget> files) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 16.0),
          child: Text(title,
              style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.softMint)),
        ),
        ...files,
        const SizedBox(height: 16),
      ],
    );
  }

  Widget _buildFileCard(BuildContext context, StudyMaterial material) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: AppTheme.glassCardDecoration,
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: material.iconColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: FaIcon(material.icon, size: 28, color: material.iconColor),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(material.fileName,
                    style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16)),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Icon(Icons.topic_outlined,
                        size: 14, color: Colors.white.withOpacity(0.5)),
                    const SizedBox(width: 4),
                    Text(material.topic,
                        style: TextStyle(
                            color: Colors.white.withOpacity(0.5),
                            fontSize: 12)),
                    const SizedBox(width: 12),
                    Icon(Icons.calendar_today_outlined,
                        size: 14, color: Colors.white.withOpacity(0.5)),
                    const SizedBox(width: 4),
                    Text(material.date,
                        style: TextStyle(
                            color: Colors.white.withOpacity(0.5),
                            fontSize: 12)),
                  ],
                ),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
            onPressed: () {
              Provider.of<StudyProvider>(context, listen: false)
                  .deleteMaterial(material.id);
            },
          ),
          IconButton(
            icon: const Icon(Icons.download_rounded, color: AppTheme.softMint),
            onPressed: () {},
          )
        ],
      ),
    );
  }
}
