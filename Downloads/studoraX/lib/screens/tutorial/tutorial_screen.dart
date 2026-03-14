import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../widgets/custom_widgets.dart';

class TutorialScreen extends StatelessWidget {
  const TutorialScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tutorial & Tips'),
        backgroundColor: AppTheme.primaryGreen,
        foregroundColor: Colors.white,
      ),
      body: FoggyBackground(
        child: ListView(
          padding: const EdgeInsets.all(16.0),
          children: [
            FadeInLeft(
              child: _buildTipCard(
                'How to use StudoraX',
                'Input your daily routines and check your Dashboard regularly to see your progress.',
                Icons.lightbulb_outline,
              ),
            ),
            FadeInRight(
              delay: const Duration(milliseconds: 200),
              child: _buildTipCard(
                'Learning Styles',
                'The app detects if you are Visual, Auditory, or Active to tailor your experience.',
                Icons.menu_book,
              ),
            ),
            FadeInLeft(
              delay: const Duration(milliseconds: 400),
              child: _buildTipCard(
                'Passion Index',
                'Your passion score is crucial. It changes based on your interactions and habits!',
                Icons.favorite_border,
              ),
            ),
            FadeInRight(
              delay: const Duration(milliseconds: 600),
              child: _buildTipCard(
                'Soft Skills',
                'We track Organization, Time Management, Communication, and Problem-Solving.',
                Icons.people_outline,
              ),
            ),
            const SizedBox(height: 24),
            FadeInUp(
              delay: const Duration(milliseconds: 800),
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primaryGreen,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 50),
                ),
                child: const Text('Got it!'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTipCard(String title, String desc, IconData icon) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: AppTheme.glassCardDecoration,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 40, color: AppTheme.primaryGreen),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppTheme.darkGreen)),
                const SizedBox(height: 8),
                Text(desc, style: const TextStyle(fontSize: 14)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
