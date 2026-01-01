import 'package:boo/domain/models/zodiac_profile.dart';

ZodiacProfile getZodiacProfile(String sign) {
  return const ZodiacProfile(
    name: 'Sagittarius',
    dateRange: 'NOVEMBER 22 - DECEMBER 21',
    element: 'Fire · Mutable',
    paragraph:
        'Sagittarius, the friendliest person at the party, treats the world like a playground. The Archer explores, learns languages, and collects stories everywhere they go. They chase adventures, remain flexible, and love the thrill of discovery. Principles matter more than fleeting feelings, so they speak their truth even when it stings. Focus can be a struggle, but once they lock onto a mission, they overcome obstacles with infectious optimism and see it through.',
  );
}
