import 'package:flutter/material.dart';
import 'dart:async';

class Debouncer {
  final Duration duration;
  Timer? _timer;
  Debouncer({required this.duration});

  void call(VoidCallback callback) {
    _timer?.cancel();
    _timer = Timer(duration, () {
      callback();
    });
  }
}
