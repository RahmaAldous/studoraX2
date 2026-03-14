import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../widgets/custom_widgets.dart';

class InputFormsScreen extends StatefulWidget {
  final int initialIndex;
  const InputFormsScreen({super.key, this.initialIndex = 0});

  @override
  State<InputFormsScreen> createState() => _InputFormsScreenState();
}

class _InputFormsScreenState extends State<InputFormsScreen> with TickerProviderStateMixin {
  late TabController _tabController;
  
  // State for all form values to ensure interactivity
  final Map<String, double> _formValues = {
    'Study Hours': 4.0,
    'Sleep Hours': 7.0,
    'Internet Usage': 6.0,
    'Social Time': 2.0,
    'Stress Level': 5.0,
    'Focus Effectiveness': 7.0,
    'Overall Life Satisfaction': 6.0,
    'Love for Major': 8.0,
    'Interest Alignment': 7.0,
    'Enjoyment Level': 6.5,
    'Time Management': 5.0,
    'Organization': 6.0,
    'Problem Solving': 7.0,
    'Communication': 8.0,
    'Teamwork': 9.0,
    'Material Understanding': 6.0,
    'Confidence Level': 5.0,
  };

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
      length: _sections.length,
      vsync: this,
      initialIndex: widget.initialIndex,
    );
    _tabController.addListener(() {
      if (!_tabController.indexIsChanging) {
        setState(() {});
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  final List<String> _sections = [
    'Profile',
    'Lifestyle',
    'Mental Health',
    'Passion',
    'Soft Skills',
    'Self Assessment'
  ];

  @override
  Widget build(BuildContext context) {
    return FoggyBackground(
      child: Column(
        children: [
          FadeInDown(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'AI Input Forms',
                    style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                  CircleAvatar(
                    backgroundColor: AppTheme.softMint.withOpacity(0.2),
                    child: const Icon(Icons.edit_note_outlined, color: AppTheme.softMint),
                  )
                ],
              ),
            ),
          ),
          TabBar(
            controller: _tabController,
            isScrollable: true,
            indicatorColor: AppTheme.softMint,
            labelColor: AppTheme.softMint,
            unselectedLabelColor: Colors.white.withOpacity(0.5),
            tabs: _sections.map((title) => Tab(text: title)).toList(),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                _buildProfileForm(),
                _buildLifestyleForm(),
                _buildMentalHealthForm(),
                _buildPassionForm(),
                _buildSoftSkillsForm(),
                _buildSelfAssessmentForm(),
              ],
            ),
          )
        ],
      ),
    );
  }

  // Common glass form wrapper
  Widget _buildFormWrapper(List<Widget> children, {required String title}) {
    final int currentIndex = _tabController.index;
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 12.0),
      child: FadeInUp(
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: AppTheme.glassCardDecoration,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white)),
              const SizedBox(height: 24),
              ...children,
              const SizedBox(height: 32),
              // Action Buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  OutlinedButton(
                    onPressed: currentIndex > 0 ? () {
                      _tabController.animateTo(currentIndex - 1);
                    } : null,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.white,
                      side: BorderSide(color: Colors.white.withOpacity(0.5)),
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    ),
                    child: const Text('Previous'),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      if (currentIndex < _sections.length - 1) {
                        _tabController.animateTo(currentIndex + 1);
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('All data successfully submitted!'), backgroundColor: AppTheme.primaryGreen));
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.primaryGreen,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                    ),
                    child: Text(currentIndex == _sections.length - 1 ? 'Submit All' : 'Next'),
                  )
                ],
              )
            ],
          ),
        ),
      ),
    );
  }

  // Build helper functions generating unified inputs
  Widget _buildGlassTextField({required String label, String? hint, int maxLines = 1}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: TextField(
        maxLines: maxLines,
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          labelStyle: TextStyle(color: Colors.white.withOpacity(0.5)),
          hintStyle: TextStyle(color: Colors.white.withOpacity(0.3)),
          filled: true,
          fillColor: Colors.white.withOpacity(0.05),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.white.withOpacity(0.2)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.white.withOpacity(0.1)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: AppTheme.softMint, width: 2),
          ),
        ),
      ),
    );
  }

  Widget _buildGlassDropdown(String label, List<String> options) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: DropdownButtonFormField<String>(
        decoration: InputDecoration(
          labelText: label,
          labelStyle: TextStyle(color: Colors.white.withOpacity(0.5)),
          filled: true,
          fillColor: Colors.white.withOpacity(0.05),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.white.withOpacity(0.2)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.white.withOpacity(0.1)),
          ),
        ),
        dropdownColor: AppTheme.primaryGreen,
        style: const TextStyle(color: Colors.white),
        items: options.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
        onChanged: (val) {},
      ),
    );
  }

  Widget _buildGlassSlider(String label, double value, Function(double) onChanged, {double max = 10, int divisions = 9}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(label, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              Text(value.toStringAsFixed(1), style: const TextStyle(color: AppTheme.softMint, fontWeight: FontWeight.bold)),
            ],
          ),
          Slider(
            value: value,
            min: 0,
            max: max,
            divisions: divisions,
            activeColor: AppTheme.softMint,
            inactiveColor: Colors.white.withOpacity(0.1),
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }

  // Individual Form Sections
  Widget _buildProfileForm() {
    return _buildFormWrapper([
      _buildGlassTextField(label: 'Student ID'),
      _buildGlassTextField(label: 'Age'),
      _buildGlassTextField(label: 'University'),
      _buildGlassDropdown('Major', ['Computer Science', 'Engineering', 'Business', 'Arts', 'Science']),
      _buildGlassDropdown('Academic Year', ['First Year', 'Second Year', 'Third Year', 'Fourth Year', 'Postgraduate']),
    ], title: 'Student Profile');
  }

  Widget _buildLifestyleForm() {
    return _buildFormWrapper([
      _buildGlassSlider('Study Hours', _formValues['Study Hours']!, (val) => setState(() => _formValues['Study Hours'] = val), max: 16, divisions: 16),
      _buildGlassSlider('Sleep Hours', _formValues['Sleep Hours']!, (val) => setState(() => _formValues['Sleep Hours'] = val), max: 12, divisions: 12),
      _buildGlassDropdown('Sleep Quality', ['Poor', 'Fair', 'Good', 'Excellent']),
      _buildGlassDropdown('Physical Activity', ['Sedentary', 'Lightly Active', 'Active', 'Very Active']),
      _buildGlassSlider('Internet Usage', _formValues['Internet Usage']!, (val) => setState(() => _formValues['Internet Usage'] = val), max: 16, divisions: 16),
      _buildGlassSlider('Social Time', _formValues['Social Time']!, (val) => setState(() => _formValues['Social Time'] = val), max: 8, divisions: 8),
      _buildGlassTextField(label: 'Major Distractions (e.g. Social Media, Games)'),
      _buildGlassDropdown('Study Time Preference', ['Morning', 'Afternoon', 'Evening', 'Late Night']),
    ], title: 'Lifestyle Data');
  }

  Widget _buildMentalHealthForm() {
    return _buildFormWrapper([
      _buildGlassSlider('Stress Level', _formValues['Stress Level']!, (val) => setState(() => _formValues['Stress Level'] = val)),
      _buildGlassSlider('Focus Effectiveness', _formValues['Focus Effectiveness']!, (val) => setState(() => _formValues['Focus Effectiveness'] = val)),
      _buildGlassSlider('Overall Life Satisfaction', _formValues['Overall Life Satisfaction']!, (val) => setState(() => _formValues['Overall Life Satisfaction'] = val)),
    ], title: 'Mental Health Logging');
  }

  Widget _buildPassionForm() {
    return _buildFormWrapper([
      _buildGlassSlider('Love for Major', _formValues['Love for Major']!, (val) => setState(() => _formValues['Love for Major'] = val)),
      _buildGlassDropdown('Major Chosen Voluntarily?', ['Yes, highly proactive', 'Somewhat', 'No, forced/advised']),
      _buildGlassSlider('Interest Alignment', _formValues['Interest Alignment']!, (val) => setState(() => _formValues['Interest Alignment'] = val)),
      _buildGlassSlider('Enjoyment Level', _formValues['Enjoyment Level']!, (val) => setState(() => _formValues['Enjoyment Level'] = val)),
      _buildGlassTextField(label: 'Future Career Plan/Dream Goal'),
      _buildGlassDropdown('Thinking of Switching Major?', ['No', 'Maybe', 'Yes']),
    ], title: 'Passion Detection');
  }

  Widget _buildSoftSkillsForm() {
    return _buildFormWrapper([
      _buildGlassSlider('Time Management', _formValues['Time Management']!, (val) => setState(() => _formValues['Time Management'] = val)),
      _buildGlassSlider('Organization', _formValues['Organization']!, (val) => setState(() => _formValues['Organization'] = val)),
      _buildGlassSlider('Problem Solving', _formValues['Problem Solving']!, (val) => setState(() => _formValues['Problem Solving'] = val)),
      _buildGlassSlider('Communication', _formValues['Communication']!, (val) => setState(() => _formValues['Communication'] = val)),
      _buildGlassSlider('Teamwork', _formValues['Teamwork']!, (val) => setState(() => _formValues['Teamwork'] = val)),
    ], title: 'Soft Skills Analysis');
  }

  Widget _buildSelfAssessmentForm() {
    return _buildFormWrapper([
      _buildGlassSlider('Material Understanding', _formValues['Material Understanding']!, (val) => setState(() => _formValues['Material Understanding'] = val)),
      _buildGlassSlider('Confidence Level', _formValues['Confidence Level']!, (val) => setState(() => _formValues['Confidence Level'] = val)),
      _buildGlassTextField(label: 'Primary Academic Obstacles...', maxLines: 4),
    ], title: 'Self Assessment Dashboard');
  }
}
