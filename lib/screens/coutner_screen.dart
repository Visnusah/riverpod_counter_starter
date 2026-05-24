import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
// Importing the counter view model which contains the logic and the counterProvider
import 'package:riverpod_test/view_model/counter_view_model.dart';

// A simple Provider that returns a static String for the App Bar title
final appBarProvider = Provider<String>((ref) {
  return "Hello App";
});

// Another example of a simple Provider returning an integer
final arkoProver = Provider<int>((ref) {
  return 1;
});

// CounterScreen extends ConsumerWidget to interact with Riverpod providers
class CounterScreen extends ConsumerWidget {
  const CounterScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // ref.watch listens to the provider and rebuilds the widget whenever the state changes
    final counter = ref.watch(counterProvider);

    return Scaffold(
      appBar: AppBar(
        // ref.read is used to read the value of the provider once
        title: Text(ref.read(appBarProvider)),
      ),
      body: Center(
        // Displaying the current state of the counter
        child: Text('Counter Value: $counter', style: const TextStyle(fontSize: 24)),
      ),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          // Button to increment the counter value
          FloatingActionButton(
            heroTag: 'increment',
            // Accessing the notifier to call the increment method
            onPressed: () => ref.read(counterProvider.notifier).increment(),
            child: const Icon(Icons.add),
          ),
          const SizedBox(width: 16),
          // Button to decrement the counter value
          FloatingActionButton(
            heroTag: 'decrement',
            // Accessing the notifier to call the decrement method
            onPressed: () => ref.read(counterProvider.notifier).decrement(),
            child: const Icon(Icons.remove),
          ),
          const SizedBox(width: 16),
          // Button to reset the counter value
          FloatingActionButton(
            heroTag: 'Reset',
            // Accessing the notifier to call the reset method
            onPressed: () => ref.read(counterProvider.notifier).reset(),
            child: const Icon(Icons.exposure_zero),
          ),
        ],
      ),
    );
  }
}
