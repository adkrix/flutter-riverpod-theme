import 'package:flutter/material.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _counterStoreName = 'counter_theme';

class CounterNotifier extends StateNotifier<int> {
  CounterNotifier() : super(0) {
    _loadSettings();
  }

  void _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getInt(_counterStoreName);
    state = saved ?? 0;
  }

  void increment() async {
    state = state + 1;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_counterStoreName, state);
  }

  void decrement() async {
    state = state - 1;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_counterStoreName, state);
  }
}

final counterNotifierProvider = StateNotifierProvider<CounterNotifier, int>((
  ref,
) {
  return CounterNotifier();
});
