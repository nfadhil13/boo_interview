// ignore_for_file: constant_identifier_names

enum MBTI {
  // Analysts
  INTJ(colorCode: teal, label: 'INTJ'),
  INTP(colorCode: teal, label: 'INTP'),
  ENTJ(colorCode: teal, label: 'ENTJ'),
  ENTP(colorCode: teal, label: 'ENTP'),

  // Diplomats
  INFJ(colorCode: purple, label: 'INFJ'),
  INFP(colorCode: purple, label: 'INFP'),
  ENFJ(colorCode: purple, label: 'ENFJ'),
  ENFP(colorCode: purple, label: 'ENFP'),

  // Sentinels
  ISTJ(colorCode: yellow, label: 'ISTJ'),
  ISFJ(colorCode: yellow, label: 'ISFJ'),
  ESTJ(colorCode: yellow, label: 'ESTJ'),
  ESFJ(colorCode: yellow, label: 'ESFJ'),

  // Explorers
  ISTP(colorCode: red, label: 'ISTP'),
  ISFP(colorCode: red, label: 'ISFP'),
  ESTP(colorCode: red, label: 'ESTP'),
  ESFP(colorCode: red, label: 'ESFP');

  final String colorCode;
  final String label;
  const MBTI({required this.colorCode, required this.label});

  static const teal = "0xFF4EDCD8";
  static const purple = "0xFFC988FF";
  static const yellow = "0xFFFFD914";
  static const red = "0xFFEF5350";
}
