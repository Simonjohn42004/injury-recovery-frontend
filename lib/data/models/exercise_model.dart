class Exercise {
  final String id;
  final String title;
  final String description;
  final String duration;
  final String iconAsset; // Or use IconData for simplicity in mock
  final int repetitions;

  const Exercise({
    required this.id,
    required this.title,
    required this.description,
    required this.duration,
    required this.iconAsset,
    required this.repetitions,
  });
}
