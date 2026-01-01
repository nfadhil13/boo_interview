import 'package:boo/core/types/mbit.dart';
import 'package:boo/domain/models/cognitive_profile.dart';

CognitiveProfile getCognitiveProfile(MBTI type) {
  return CognitiveProfile(
    functions: const [
      CognitiveFunctionSection(
        badge: 'DOMINANT',
        title: 'Te – Extraverted Thinking',
        subtitle: 'Strategic Command',
        iconColor: '0xFF42A5F5', // Blue
        paragraph:
            "Te drives ENTJs to turn vision into concrete action. It scans systems for inefficiencies, organizes people, and sets measurable goals so progress is inevitable.\n\nThis function keeps emotions in check, favors evidence over guesswork, and makes sure every meeting ends with a plan.",
      ),
      CognitiveFunctionSection(
        badge: 'AUXILIARY',
        title: 'Ni – Intuition',
        subtitle: 'Introverted Intuition',
        iconColor: '0xFFAB47BC', // Purple
        paragraph:
            'Introverted Intuition bestows the gift of “seeing ahead.” It strings together patterns, uncovering the underlying meaning behind events and spotting long-term implications.\n\nNi helps ENTJs step back from the hustle, asking why systems exist and how they can be reinvented for the future.',
      ),
      CognitiveFunctionSection(
        badge: 'TERTIARY',
        title: 'Se – Extraverted Sensing',
        subtitle: 'In-the-Moment Awareness',
        iconColor: '0xFF66BB6A', // Green
        paragraph:
            'Se keeps Commanders plugged into what is happening right now. It notices opportunities, reads the room, and fuels their taste for bold experiences.\n\nWhen healthy, Se helps them respond quickly and enjoy life beyond the to‑do list.',
      ),
      CognitiveFunctionSection(
        badge: 'INFERIOR',
        title: 'Fi – Introverted Feeling',
        subtitle: 'Inner Values',
        iconColor: '0xFFFF7043', // Deep Orange
        paragraph:
            'Fi is the quiet moral compass. It reminds ENTJs that people are not just resources and that authenticity matters as much as efficiency.\n\nDeveloping Fi gives them empathy, helping them lead with conviction and heart.',
      ),
      // Added 4 more examples below with different badge, color, and illustrative content
      CognitiveFunctionSection(
        badge: 'SHADOW 1',
        title: 'Ti – Introverted Thinking',
        subtitle: 'Analytical Precision',
        iconColor: '0xFF26C6DA', // Cyan
        paragraph:
            'Ti adds a layer of analytical rigor, prompting deep dives into logic, inconsistencies, and frameworks. Though less prominent for ENTJs, it surfaces in tasks that require dissecting complex problems or untangling “why” an approach works at its core.',
      ),
      CognitiveFunctionSection(
        badge: 'SHADOW 2',
        title: 'Ne – Extraverted Intuition',
        subtitle: 'Idea Generation',
        iconColor: '0xFFFFD600', // Yellow
        paragraph:
            'Ne opens up divergent thinking, brainstorming possibilities, and connecting unexpected ideas. ENTJs might rely on Ne when exploring innovative strategies or during creative collaborations.',
      ),
      CognitiveFunctionSection(
        badge: 'SHADOW 3',
        title: 'Si – Introverted Sensing',
        subtitle: 'Memory Recall',
        iconColor: '0xFFA1887F', // Brown
        paragraph:
            'Si quietly catalogs and references past experiences, helping ENTJs avoid repeating mistakes and maintain helpful routines. This function becomes relevant when details or tradition are unexpectedly valuable.',
      ),
      CognitiveFunctionSection(
        badge: 'SHADOW 4',
        title: 'Fe – Extraverted Feeling',
        subtitle: 'Group Harmony',
        iconColor: '0xFFEC407A', // Pink
        paragraph:
            'Fe seeks harmony and connection, tuning into group values and social dynamics. Though less conscious, ENTJs may draw on Fe when building consensus or reading the emotional climate of a team.',
      ),
    ],
  );
}
