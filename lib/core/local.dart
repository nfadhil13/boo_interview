import 'package:flutter/material.dart';

// Use class instead of constants to allow for more flexiblity
abstract class Dictionary {
  static Dictionary get defaultInstance => EnglishDictionary();

  String get home;

  String get appName => 'My-Boo';

  String get interests;

  String get lookingFor;

  String get languages;

  String get swipeToLearnMore;
}

class EnglishDictionary extends Dictionary {
  @override
  String get home => 'Home';

  @override
  String get lookingFor => 'Looking For';

  @override
  String get interests => 'Interests';

  @override
  String get languages => 'Languages';

  @override
  String get swipeToLearnMore => 'Swipe to learn more';
}

class AppLocalizationProvider extends InheritedWidget {
  final Dictionary dictionary;

  const AppLocalizationProvider({
    super.key,
    required this.dictionary,
    required super.child,
  });

  static AppLocalizationProvider of(BuildContext context) {
    final AppLocalizationProvider? result = context
        .dependOnInheritedWidgetOfExactType<AppLocalizationProvider>();
    assert(result != null, 'No AppLocalization found in context');
    return result!;
  }

  @override
  bool updateShouldNotify(AppLocalizationProvider oldWidget) {
    return dictionary != oldWidget.dictionary;
  }
}

extension BuildContextLocalizationExtension on BuildContext {
  Dictionary get local => AppLocalizationProvider.of(this).dictionary;
}
