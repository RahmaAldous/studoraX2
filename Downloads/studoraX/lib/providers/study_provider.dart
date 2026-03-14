import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class StudySubject {
  final String id;
  final String name;
  Color color;
  final String weeklyGoal;

  StudySubject({
    required this.id,
    required this.name,
    required this.color,
    this.weeklyGoal = '5 hours',
  });
}

class StudyPlannerColumn {
  final String id;
  final String name;

  StudyPlannerColumn({required this.id, required this.name});
}

class StudyScheduleSession {
  final String id;
  final String subjectId;
  final String topicId;
  final String? materialId;
  final String? columnId; // Link to a custom column
  final String dayOfWeek;
  final String startTime;
  final String duration;
  final String priority;
  final String type; // e.g., 'Revision', 'Practice', 'Assignment'

  StudyScheduleSession({
    required this.id,
    required this.subjectId,
    required this.topicId,
    this.materialId,
    this.columnId,
    required this.dayOfWeek,
    required this.startTime,
    required this.duration,
    required this.priority,
    required this.type,
  });
}

class StudyTopic {
  final String id;
  final String subjectId;
  final String name;

  StudyTopic({
    required this.id,
    required this.subjectId,
    required this.name,
  });
}

class StudyTask {
  final String id;
  final String topicId;
  final String description;
  final String priority;
  final String subject;
  final String timeEstimate;
  bool isCompleted;
  final bool isAiGenerated; // Requirement: Linked ONLY to AI recommendations

  StudyTask({
    required this.id,
    required this.topicId,
    required this.description,
    required this.priority,
    required this.subject,
    required this.timeEstimate,
    this.isCompleted = false,
    this.isAiGenerated = false,
  });
}

class StudentProfile {
  final String name;
  final String email;
  final String studentId;
  final String university;
  final String degree;
  final String academicYear;
  final double studyHoursPreference;
  final double sleepHoursPreference;
  final String sleepQuality;
  final String physicalActivity;
  final String studyTimePreference;
  final double stressLevel;
  final double focusEffectiveness;
  final double lifeSatisfaction;
  final double passionLevel;
  final double timeManagement;
  final double communication;
  final double teamwork;

  StudentProfile({
    this.name = 'Jane Doe',
    this.email = 'jane.doe@university.edu',
    this.studentId = 'SX-2024-9981',
    this.university = 'Studora University',
    this.degree = 'Computer Science',
    this.academicYear = 'Third Year',
    this.studyHoursPreference = 6.0,
    this.sleepHoursPreference = 8.0,
    this.sleepQuality = 'Good',
    this.physicalActivity = 'Active',
    this.studyTimePreference = 'Morning',
    this.stressLevel = 4.0,
    this.focusEffectiveness = 8.0,
    this.lifeSatisfaction = 7.0,
    this.passionLevel = 9.0,
    this.timeManagement = 7.0,
    this.communication = 8.0,
    this.teamwork = 8.5,
  });

  StudentProfile copyWith({
    String? name,
    String? email,
    String? studentId,
    String? university,
    String? degree,
    String? academicYear,
    double? studyHoursPreference,
    double? sleepHoursPreference,
    String? sleepQuality,
    String? physicalActivity,
    String? studyTimePreference,
    double? stressLevel,
    double? focusEffectiveness,
    double? lifeSatisfaction,
    double? passionLevel,
    double? timeManagement,
    double? communication,
    double? teamwork,
  }) {
    return StudentProfile(
      name: name ?? this.name,
      email: email ?? this.email,
      studentId: studentId ?? this.studentId,
      university: university ?? this.university,
      degree: degree ?? this.degree,
      academicYear: academicYear ?? this.academicYear,
      studyHoursPreference: studyHoursPreference ?? this.studyHoursPreference,
      sleepHoursPreference: sleepHoursPreference ?? this.sleepHoursPreference,
      sleepQuality: sleepQuality ?? this.sleepQuality,
      physicalActivity: physicalActivity ?? this.physicalActivity,
      studyTimePreference: studyTimePreference ?? this.studyTimePreference,
      stressLevel: stressLevel ?? this.stressLevel,
      focusEffectiveness: focusEffectiveness ?? this.focusEffectiveness,
      lifeSatisfaction: lifeSatisfaction ?? this.lifeSatisfaction,
      passionLevel: passionLevel ?? this.passionLevel,
      timeManagement: timeManagement ?? this.timeManagement,
      communication: communication ?? this.communication,
      teamwork: teamwork ?? this.teamwork,
    );
  }
}

class StudyMaterial {
  final String id;
  final String topicId;
  final String fileName;
  final String date;
  final String subject;
  final String topic;
  final dynamic icon;
  final Color iconColor;

  StudyMaterial({
    required this.id,
    required this.topicId,
    required this.fileName,
    required this.date,
    required this.subject,
    required this.topic,
    required this.icon,
    required this.iconColor,
  });
}

class StudyProvider extends ChangeNotifier {
  final List<StudySubject> _subjects = [
    StudySubject(id: 's1', name: 'Mathematics', color: Colors.orange, weeklyGoal: '8 hours'),
    StudySubject(id: 's2', name: 'Physics', color: Colors.blueAccent, weeklyGoal: '6 hours'),
    StudySubject(id: 's3', name: 'Programming', color: const Color(0xffa8efb4), weeklyGoal: '10 hours'),
  ];

  final List<StudyTopic> _topics = [
    StudyTopic(id: 't1', subjectId: 's1', name: 'Calculus'),
    StudyTopic(id: 't2', subjectId: 's1', name: 'Linear Algebra'),
    StudyTopic(id: 't3', subjectId: 's2', name: 'Quantum Mechanics'),
    StudyTopic(id: 't4', subjectId: 's2', name: 'Thermodynamics'),
    StudyTopic(id: 't5', subjectId: 's3', name: 'Data Structures'),
    StudyTopic(id: 't6', subjectId: 's3', name: 'Algorithms'),
  ];

  final List<StudyTask> _tasks = [
    StudyTask(id: '1', topicId: 't5', description: 'Review programming lecture notes', priority: 'High Priority', subject: 'Programming', timeEstimate: '1 hour', isCompleted: true, isAiGenerated: true),
    StudyTask(id: '2', topicId: 't1', description: 'Practice 5 Calculus problems', priority: 'Medium Priority', subject: 'Mathematics', timeEstimate: '45 mins', isAiGenerated: true),
    StudyTask(id: '3', topicId: 't4', description: 'Read Thermodynamics chapter 3', priority: 'High Priority', subject: 'Physics', timeEstimate: '1.5 hours', isAiGenerated: true),
    StudyTask(id: '4', topicId: 't1', description: 'Complete Mathematics focus block', priority: 'Low Priority', subject: 'Mathematics', timeEstimate: '10 mins', isAiGenerated: true),
  ];

  final List<StudyMaterial> _materials = [
    StudyMaterial(id: 'm1', topicId: 't1', fileName: 'Calculus_Notes.pdf', date: 'Oct 24, 2026', subject: 'Mathematics', topic: 'Calculus', icon: FontAwesomeIcons.filePdf, iconColor: Colors.redAccent),
    StudyMaterial(id: 'm2', topicId: 't2', fileName: 'Algebra_Cheatsheet.docx', date: 'Oct 25, 2026', subject: 'Mathematics', topic: 'Linear Algebra', icon: FontAwesomeIcons.fileWord, iconColor: Colors.blueAccent),
    StudyMaterial(id: 'm3', topicId: 't5', fileName: 'Data_Structures.pdf', date: 'Oct 26, 2026', subject: 'Programming', topic: 'Trees & Graphs', icon: FontAwesomeIcons.filePdf, iconColor: Colors.redAccent),
    StudyMaterial(id: 'm4', topicId: 't6', fileName: 'Algorithm_Complexity.xlsx', date: 'Oct 27, 2026', subject: 'Programming', topic: 'O-Notation', icon: FontAwesomeIcons.fileExcel, iconColor: const Color(0xffa8efb4)),
  ];

  final Set<String> _scheduleSubjectIds = {'s1', 's2', 's3'};
  final List<StudyScheduleSession> _sessions = [];

  final List<StudyPlannerColumn> _plannerColumns = [
    StudyPlannerColumn(id: 'col_1', name: 'Weekly Planner'),
  ];

  StudentProfile _studentProfile = StudentProfile();

  List<StudySubject> get subjects => _subjects;
  List<StudyTopic> get topics => _topics;
  List<StudyTask> get tasks => _tasks;
  List<StudyMaterial> get materials => _materials;
  Set<String> get scheduleSubjectIds => _scheduleSubjectIds;
  List<StudyScheduleSession> get sessions => _sessions;
  List<StudyPlannerColumn> get plannerColumns => _plannerColumns;
  StudentProfile get studentProfile => _studentProfile;

  double get completionRate {
    if (_tasks.isEmpty) return 0.0;
    return _tasks.where((t) => t.isCompleted).length / _tasks.length;
  }

  void addPlannerColumn(String name) {
    _plannerColumns.add(StudyPlannerColumn(id: 'col_${DateTime.now().millisecondsSinceEpoch}', name: name));
    notifyListeners();
  }

  void deletePlannerColumn(String id) {
    _plannerColumns.removeWhere((c) => c.id == id);
    _sessions.removeWhere((s) => s.columnId == id);
    notifyListeners();
  }

  void addSession(StudyScheduleSession session) {
    _sessions.add(session);
    
    // Auto-generate task
    final subject = _subjects.firstWhere((s) => s.id == session.subjectId);
    final topic = _topics.firstWhere((t) => t.id == session.topicId);
    
    addTask(StudyTask(
      id: 'session_task_${session.id}',
      topicId: session.topicId,
      description: '${session.type}: ${topic.name} (${session.startTime})',
      priority: session.priority,
      subject: subject.name,
      timeEstimate: session.duration,
      isAiGenerated: false, // Independent from AI Recommendations
    ));
    
    notifyListeners();
  }

  void deleteSession(String id) {
    _sessions.removeWhere((s) => s.id == id);
    _tasks.removeWhere((t) => t.id == 'session_task_$id');
    notifyListeners();
  }

  void toggleScheduleSubject(String subjectId) {
    if (_scheduleSubjectIds.contains(subjectId)) {
      _scheduleSubjectIds.remove(subjectId);
    } else {
      _scheduleSubjectIds.add(subjectId);
    }
    notifyListeners();
  }

  // --- Subjects Management ---
  void addSubject(StudySubject subject) {
    _subjects.add(subject);
    notifyListeners();
  }

  void deleteSubject(String id) {
    _subjects.removeWhere((s) => s.id == id);
    // Cascade delete topics
    final relatedTopicIds = _topics.where((t) => t.subjectId == id).map((t) => t.id).toList();
    _topics.removeWhere((t) => t.subjectId == id);
    
    // Cascade delete tasks
    _tasks.removeWhere((t) => relatedTopicIds.contains(t.topicId) || t.subject == id); // Also check subject name for legacy safety
    
    // Cascade delete materials
    _materials.removeWhere((m) => relatedTopicIds.contains(m.topicId) || m.subject == id);
    
    notifyListeners();
  }

  // --- Topics Management ---
  void addTopic(StudyTopic topic) {
    _topics.add(topic);
    notifyListeners();
  }

  void deleteTopic(String id) {
    _topics.removeWhere((t) => t.id == id);
    // Cascade delete tasks
    _tasks.removeWhere((t) => t.topicId == id);
    // Cascade delete materials
    _materials.removeWhere((m) => m.topicId == id);
    notifyListeners();
  }

  // --- Tasks & Materials ---
  void toggleTask(String id) {
    final index = _tasks.indexWhere((t) => t.id == id);
    if (index != -1) {
      _tasks[index].isCompleted = !_tasks[index].isCompleted;
      notifyListeners();
    }
  }

  void addMaterial(StudyMaterial material) {
    _materials.add(material);
    notifyListeners();
  }

  void deleteMaterial(String id) {
    _materials.removeWhere((m) => m.id == id);
    notifyListeners();
  }

  void addTask(StudyTask task) {
    _tasks.add(task);
    notifyListeners();
  }

  void updateTaskPriority(String taskId, String newPriority) {
    final index = _tasks.indexWhere((t) => t.id == taskId);
    if (index != -1) {
      _tasks[index] = StudyTask(
        id: _tasks[index].id,
        topicId: _tasks[index].topicId,
        description: _tasks[index].description,
        priority: newPriority,
        subject: _tasks[index].subject,
        timeEstimate: _tasks[index].timeEstimate,
        isCompleted: _tasks[index].isCompleted,
        isAiGenerated: _tasks[index].isAiGenerated,
      );
      notifyListeners();
    }
  }

  void updateSessionPriority(String sessionId, String newPriority) {
    final index = _sessions.indexWhere((s) => s.id == sessionId);
    if (index != -1) {
      _sessions[index] = StudyScheduleSession(
        id: _sessions[index].id,
        subjectId: _sessions[index].subjectId,
        topicId: _sessions[index].topicId,
        materialId: _sessions[index].materialId,
        columnId: _sessions[index].columnId,
        dayOfWeek: _sessions[index].dayOfWeek,
        startTime: _sessions[index].startTime,
        duration: _sessions[index].duration,
        priority: newPriority,
        type: _sessions[index].type,
      );
      // Also update the linked task if it exists
      updateTaskPriority('session_task_$sessionId', newPriority);
      notifyListeners();
    }
  }

  void updateSubjectPriority(String subjectId, Color newColor) {
    final index = _subjects.indexWhere((s) => s.id == subjectId);
    if (index != -1) {
      _subjects[index] = StudySubject(
        id: _subjects[index].id,
        name: _subjects[index].name,
        color: newColor,
        weeklyGoal: _subjects[index].weeklyGoal,
      );
      notifyListeners();
    }
  }

  void updateProfile(StudentProfile profile) {
    _studentProfile = profile;
    notifyListeners();
  }
}
