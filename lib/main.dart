import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'services/services.dart';
import 'home_screen.dart';

void main() {
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsNotifierProvider); // Read the theme mode

    return MaterialApp(
      title: 'Riverpod Themed App',
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: settings.theme,
      home: const HomeScreen(),
    );
  }
}
