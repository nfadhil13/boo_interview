class CognitiveFunctionSection {
  final String badge;
  final String title;
  final String subtitle;
  final String paragraph;
  final String iconColor;

  const CognitiveFunctionSection({
    required this.badge,
    required this.title,
    required this.subtitle,
    required this.paragraph,
    required this.iconColor,
  });
}

class CognitiveProfile {
  final List<CognitiveFunctionSection> functions;
  const CognitiveProfile({required this.functions});
}
