import 'package:boo/core/types/mbit.dart';
import 'package:boo/domain/models/personality_profile.dart';

PersonalityProfile _example() => PersonalityProfile(
  type: MBTI.ENTJ,
  nickname: 'Commander',
  headline:
      'Commanders are masters of efficiency; formidable, confident, and a force to be reckoned with.',
  metrics: [
    PersonalityMetric(label: 'Extroverted', value: .53),
    PersonalityMetric(label: 'Intuitive', value: .56),
    PersonalityMetric(label: 'Thinking', value: .58),
    PersonalityMetric(label: 'Judging', value: .72),
  ],
  sections: [
    PersonalitySection(
      emoji: '👍',
      title: 'Strengths',
      highlightPoints: [
        'Energetic',
        'Self-confident',
        'Strong-willed',
        'Strategic',
        'Charismatic',
        'Inspiring',
        'Ambitious',
        'Efficient',
        'Bold',
        'Innovative',
        'Knowledgeable',
      ],
    ),
    PersonalitySection(
      emoji: '👎',
      title: 'Weaknesses',
      highlightPoints: [
        'Stubborn and dominant',
        'Blunt',
        'Intolerant',
        'Impatient',
        'Arrogant',
        'Poor at handling emotions',
        'Cold and ruthless',
      ],
    ),
    PersonalitySection(
      emoji: '😍',
      title: 'Attracted By',
      subtitle: 'Qualities they love',
      highlightPoints: [
        'Loyal',
        'Competent',
        'Supportive',
        'Dependable',
        'Sincere',
        'Soft & gentle',
        'Authentic',
        'Having depth',
        'Rational',
        'Caring',
        'Thoughtful',
        'Timely',
      ],
    ),
    PersonalitySection(
      emoji: '😡',
      title: 'Pet Peeves',
      highlightPoints: [
        'Insincere',
        'Passive aggressive',
        'Controlling',
        'Manipulative',
        'Incompetent',
        'Lazy',
        'Disorganized',
        'Tardy',
        'Overemotional',
        'Irrational',
        'Overformal',
        'Superficial',
      ],
    ),
    PersonalitySection(
      emoji: '⚽',
      title: 'Likely Interests',
      highlightPoints: [
        'History',
        'Museums',
        'Strategy',
        'Documentaries',
        'Sports',
        'Art',
        'Music',
        'Startups',
        'Working',
        'Culture',
        'Philosophy',
        'Psychology',
        'Adventure',
        'New experiences',
      ],
    ),
    PersonalitySection(
      emoji: '🎁',
      title: 'Love Languages',
      highlightPoints: [
        '1. Quality Time',
        '2. Physical Touch',
        '3. Words of Affirmation',
        '4. Acts of Service',
        '5. Gifts',
      ],
    ),
    PersonalitySection(
      emoji: '🐥',
      title: 'Mating Call',
      subtitle: 'How to know if they like you',
      paragraphs: [
        'Commanders hate wasting time, so if they like you they will let you know directly. They will ask about your hopes and dreams to see whether your futures align, and they avoid any dating games or ambiguity.',
      ],
    ),
    PersonalitySection(
      emoji: '💍',
      title: 'Relationship Material',
      subtitle: 'Values they\'ll cuff you for',
      paragraphsAsBullets: true,
      paragraphs: [
        'Support their mission or career and be their partner in crime.',
        'Keep investing in personal growth and education to earn their respect.',
        'Stay dependable and on time. They can\'t stand inefficiency.',
        'Display loyalty and commitment, especially when things get tough.',
      ],
    ),
    PersonalitySection(
      emoji: '😘',
      title: 'Flirting Tips',
      doItems: [
        'Let them take charge—they enjoy the lead.',
        'Be soft and gentle to balance their strong personality.',
        'Stay authentic so they can trust you.',
        'Appreciate their competence and creativity.',
        'Lean into deep, future-focused conversations.',
      ],
      dontItems: [
        'Play mental or manipulative games.',
        'Flirt with others to spark jealousy.',
        'Rely on small talk and gossip.',
        'Pressure them to open up emotionally too soon.',
        'Be passive aggressive or controlling.',
      ],
    ),
    PersonalitySection(
      emoji: '🧠',
      title: 'Love Philosophy',
      paragraphs: [
        'Commanders want someone who can talk ideas, plan big futures, and keep commitments. They are thoughtful daters who move on quickly if a relationship feels like a dead-end, and they expect their partner to grow alongside them.',
      ],
    ),
    PersonalitySection(
      emoji: '🌹',
      title: 'Ideal Date',
      paragraphs: [
        'A unique experience that sparks conversation—think learning something new together, analyzing a documentary, or exploring an activity they have never tried.',
      ],
    ),
    PersonalitySection(
      emoji: '😱',
      title: 'Relationship Fear',
      paragraphs: [
        'Being held back by someone who can\'t keep up with their ambition or doesn\'t support their grand goals.',
      ],
    ),
    PersonalitySection(
      emoji: '🤞',
      title: 'Secret Desire',
      paragraphs: [
        'Beyond their rational exterior, they crave meaning, emotional openness, and a legacy that outlives financial success.',
      ],
    ),
    PersonalitySection(
      emoji: '🤝',
      title: 'Friendship Philosophy',
      paragraphs: [
        'They thrive with friends who value growth, accountability, and thought-provoking conversations. They may appear tough, but they are heartfelt under the armor.',
      ],
    ),
    PersonalitySection(
      emoji: '🧘',
      title: 'Personal Outlook',
      paragraphs: [
        'Optimistic strategists who seek improvement in every opportunity, ENTJs think ahead, refine skills, and strive for fairness.',
      ],
    ),
    PersonalitySection(
      emoji: '🤙',
      title: 'Hanging Out',
      paragraphs: [
        'They are usually the ones to plan get-togethers—quiz nights, sports, or anything that mixes fun with purpose.',
      ],
    ),
    PersonalitySection(
      emoji: '🗣',
      title: 'Communication Style',
      paragraphs: [
        'Direct, analytical, and fearless. They speak up to bring clarity and momentum.',
      ],
    ),
    PersonalitySection(
      emoji: '🤷',
      title: 'Stereotype',
      paragraphs: [
        'People assume they are workaholics, but Commanders genuinely want to empower others to reach their potential.',
      ],
    ),
    PersonalitySection(
      emoji: '🤫',
      title: 'Conflicts',
      paragraphs: [
        'They face conflict head-on, using wit, willpower, and charisma to resolve differences and keep things moving.',
      ],
    ),
  ],
);

final Map<MBTI, PersonalityProfile> _profiles = {MBTI.ENTJ: _example()};

PersonalityProfile getProfileByMBTI(MBTI type) {
  return _profiles[type] ?? _example();
}
