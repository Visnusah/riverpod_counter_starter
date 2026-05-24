import 'package:flutter_riverpod/flutter_riverpod.dart';

// A provider that exposes a CounterViewModel and its state (an integer)
final counterProvider = NotifierProvider<CounterViewModel, int>(() => CounterViewModel(),);

// A ViewModel class that manages the logic and state for a counter
class CounterViewModel extends Notifier<int> {
  // The build method initializes the state; it is called when the provider is first read
  @override
  int build() {
    return 1; // Initial counter value
  }

  // Increments the current state value
  void increment() => state++;

  // Decrements the current state value
  void decrement() => state--;

  // Resets the state value to zero
  void reset() => state = 0;
}