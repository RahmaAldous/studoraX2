import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import '../../theme/app_theme.dart';
import '../../widgets/custom_widgets.dart';

class AIFeedbackScreen extends StatelessWidget {
  const AIFeedbackScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return FoggyBackground(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FadeInDown(
              child: const Text('AI Insight & Feedback', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white)),
            ),
            const SizedBox(height: 32),
            FadeInUp(
              child: Container(
                padding: const EdgeInsets.all(24),
                decoration: AppTheme.glassCardDecoration,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Current Weakness Profile', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)),
                    const SizedBox(height: 16),
                    Text(
                      'Based on your inputs, the AI detects a strong discrepancy between your passion for the major and your perceived performance. The primary obstacle is inconsistent Time Management and inadequate Soft Skills (Communication). Your stress levels spike precisely before exams because of late preparation.',
                      style: TextStyle(color: Colors.white.withOpacity(0.8), fontSize: 15, height: 1.5),
                    ),
                    const SizedBox(height: 24),
                    const Divider(color: Colors.white10),
                    const SizedBox(height: 24),
                    const Text('Automated Improvement Plan', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)),
                    const SizedBox(height: 16),
                    _buildStep('Phase 1', 'Focus on 7h daily sleep and 2h daily dedicated study blocks.'),
                    _buildStep('Phase 2', 'Implement active recall testing for subjects identified as hard.'),
                    _buildStep('Phase 3', 'Enhance teamwork via soft skills modules in the Recommendations tab.'),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStep(String step, String desc) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('$step: ', style: const TextStyle(color: AppTheme.softMint, fontWeight: FontWeight.bold, fontSize: 16)),
          Expanded(child: Text(desc, style: const TextStyle(color: Colors.white, fontSize: 15))),
        ],
      ),
    );
  }
}
