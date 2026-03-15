import 'dart:async';
import 'package:flutter/material.dart';

class CountdownProvider with ChangeNotifier {
  static const double totalValue = 8500000; // 85 Lakh
  final DateTime targetDate = DateTime(2026, 6, 1);

  Duration _remainingTime = Duration.zero;
  double _valuePerDay = 0;
  double _valuePerHour = 0;
  double _valuePerMinute = 0;
  double _valuePerSecond = 0;
  double _progress = 0;
  final DateTime _startDate = DateTime(2026, 1, 1); // For progress calculation

  CountdownProvider() {
    _updateTime();
    Timer.periodic(const Duration(seconds: 1), (timer) {
      _updateTime();
    });
  }

  Duration get remainingTime => _remainingTime;
  double get valuePerDay => _valuePerDay;
  double get valuePerHour => _valuePerHour;
  double get valuePerMinute => _valuePerMinute;
  double get valuePerSecond => _valuePerSecond;
  double get progress => _progress;

  void _updateTime() {
    final now = DateTime.now();
    if (now.isAfter(targetDate)) {
      _remainingTime = Duration.zero;
    } else {
      _remainingTime = targetDate.difference(now);
    }

    // Calculate total days (including fractional days)
    double remainingDays = _remainingTime.inSeconds / (24 * 60 * 60);

    if (remainingDays > 0) {
      _valuePerDay = totalValue / remainingDays;
      _valuePerHour = _valuePerDay / 24;
      _valuePerMinute = _valuePerHour / 60;
      _valuePerSecond = _valuePerMinute / 60;
    } else {
      _valuePerDay = 0;
      _valuePerHour = 0;
      _valuePerMinute = 0;
      _valuePerSecond = 0;
    }

    // Calculate progress
    if (now.isBefore(_startDate)) {
      _progress = 0;
    } else if (now.isAfter(targetDate)) {
      _progress = 1.0;
    } else {
      final totalDuration = targetDate.difference(_startDate).inSeconds;
      final elapsedDuration = now.difference(_startDate).inSeconds;
      _progress = elapsedDuration / totalDuration;
    }

    notifyListeners();
  }
}
