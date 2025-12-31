import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/models/voma_task_model.dart';

class VomaCategoryScreen extends StatelessWidget {
  const VomaCategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightBackground,
      appBar: AppBar(
        title: const Text('Select Category'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: GridView.count(
        padding: const EdgeInsets.all(16),
        crossAxisCount: 2,
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        children: VomaCategory.values.map((category) {
          return _buildCategoryCard(context, category);
        }).toList(),
      ),
    );
  }

  Widget _buildCategoryCard(BuildContext context, VomaCategory category) {
    IconData icon;
    Color color;

    switch (category) {
      case VomaCategory.shoulder:
        icon = Icons.accessibility_new_rounded;
        color = AppColors.medicalBlue;
        break;
      case VomaCategory.wrist:
        icon = Icons.back_hand_rounded;
        color = AppColors.medicalTeal;
        break;
      case VomaCategory.elbow:
        icon = Icons.front_hand_rounded; // Best approximation
        color = AppColors.softGreen;
        break;
      case VomaCategory.hand:
        icon = Icons.pan_tool_rounded;
        color = AppColors.warningAmber;
        break;
    }

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: InkWell(
        onTap: () {
          Navigator.pushNamed(context, '/voma-tasks', arguments: category);
        },
        borderRadius: BorderRadius.circular(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color, size: 32),
            ),
            const SizedBox(height: 16),
            Text(
              category.displayName,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
