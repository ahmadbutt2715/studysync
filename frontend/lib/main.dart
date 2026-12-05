import 'package:material_ui/material_ui.dart';
import 'app_colors.dart';
import 'home_page.dart';



void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'StudySync',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: primary,
          primary: primary,
          onPrimary: textOnPrimary,
          error: error,
          surface: Colors.white,
          onSurface: textPrimary,
          onSurfaceVariant: textSecondary,
        ),
        scaffoldBackgroundColor: background,
        inputDecorationTheme: const InputDecorationThemeData(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(),
        ),
      ),
      home: const HomePage(),
    );
  }
}