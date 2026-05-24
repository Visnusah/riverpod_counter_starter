import 'package:flutter/material.dart'; // Import the Flutter Material design package
import 'package:flutter_riverpod/flutter_riverpod.dart'; // Import the Riverpod package for state management
import 'package:riverpod_test/app.dart'; // Import the main App widget from the local directory

// The entry point of the application
void main() {
  // runApp starts the Flutter application
  runApp(
    // ProviderScope is a widget that stores the state of all providers.
    // It must wrap the root of the application for Riverpod to function.
    ProviderScope(
      child: App(), // Initialize the root App widget
    ),
  );
}