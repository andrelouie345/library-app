import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'viewmodels/book_viewmodel.dart';
import 'views/book_library_view.dart';

void main() {
  runApp(const MyApp());
}

/// MyApp is the entry point of the Personal Book Library application
/// It wraps the application with ChangeNotifierProvider to enable state management
/// This structure separates concerns following the MVVM architectural pattern
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // ChangeNotifierProvider wraps the entire app to provide BookViewModel
    // This allows any widget in the app to access and react to state changes
    return ChangeNotifierProvider(
      // Create a new instance of BookViewModel to manage the library state
      create: (context) => BookViewModel(),
      child: MaterialApp(
        title: 'Personal Book Library',
        theme: ThemeData(
          // Deepurple is chosen as the primary color for a professional appearance
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        // BookLibraryView is set as the home screen, replacing the default demo widgets
        home: const BookLibraryView(),
      ),
    );
  }
}
