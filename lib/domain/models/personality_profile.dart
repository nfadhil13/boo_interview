import 'package:boo/core/types/mbit.dart';

class PersonalityMetric {
  final String label;
  final double value;
  const PersonalityMetric({required this.label, required this.value});
}

class PersonalitySection {
  final String emoji;
  final String title;
  final String? subtitle;
  final List<String>? paragraphs;
  final bool paragraphsAsBullets;
  final List<String>? highlightPoints;
  final List<String>? doItems;
  final List<String>? dontItems;

  const PersonalitySection({
    required this.emoji,
    required this.title,
    this.subtitle,
    this.paragraphs,
    this.paragraphsAsBullets = false,
    this.highlightPoints,
    this.doItems,
    this.dontItems,
  });
}

class PersonalityProfile {
  final MBTI type;
  final String nickname;
  final String headline;
  final List<PersonalityMetric> metrics;
  final List<PersonalitySection> sections;

  const PersonalityProfile({
    required this.type,
    required this.nickname,
    required this.headline,
    required this.metrics,
    required this.sections,
  });

  factory PersonalityProfile.generic(MBTI type) => PersonalityProfile(
    type: type,
    nickname: '${type.label} Type',
    headline:
        'Detailed insights for ${type.label} are coming soon. Stay tuned!',
    metrics: const [
      PersonalityMetric(label: 'Energy', value: 0.5),
      PersonalityMetric(label: 'Intuition', value: 0.5),
      PersonalityMetric(label: 'Thinking', value: 0.5),
      PersonalityMetric(label: 'Judging', value: 0.5),
    ],
    sections: const [],
  );
}
