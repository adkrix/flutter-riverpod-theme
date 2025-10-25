import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'services/services.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final counter = ref.watch(counterNotifierProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Themed App'),
        actions: [
          // Use a Switch or IconButton to toggle the theme
          Switch(
            value: ref.watch(settingsNotifierProvider).theme == ThemeMode.dark,
            onChanged: (value) {
              ref
                  .read(settingsNotifierProvider.notifier)
                  .toggleTheme(); // Call the method to change theme
            },
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('You have pushed buttons many times:'),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () {
                    ref
                        .read(counterNotifierProvider.notifier)
                        .decrement(); // Call the method to change theme
                  },
                  child: const Icon(Icons.remove),
                ),
                const SizedBox(width: 24),
                Text(
                  '$counter',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(width: 24),
                ElevatedButton(
                  onPressed: () {
                    ref.read(counterNotifierProvider.notifier).increment();
                  },
                  child: const Icon(Icons.add),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
