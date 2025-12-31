enum VomaCategory { shoulder, wrist, elbow, hand }

extension VomaCategoryExtension on VomaCategory {
  String get displayName {
    switch (this) {
      case VomaCategory.shoulder:
        return 'Shoulder';
      case VomaCategory.wrist:
        return 'Wrist';
      case VomaCategory.elbow:
        return 'Elbow';
      case VomaCategory.hand:
        return 'Hand';
    }
  }
}

class VomaTask {
  final String id;
  final String title;
  final String description;
  final VomaCategory category;
  // Thresholds for completion
  final double targetAngle; // e.g., degrees of motion needed
  final double targetStability; // required stability score
  final Duration holdDuration; // how long to hold the position

  const VomaTask({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    this.targetAngle = 90.0,
    this.targetStability = 70.0,
    this.holdDuration = const Duration(seconds: 3),
  });
}
