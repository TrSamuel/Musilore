import 'package:material_ui/material_ui.dart';

import 'core/theme/app_colors.dart';
import 'view/pages/home/home_page.dart';

class MusiloreApp extends StatelessWidget {
  const MusiloreApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Musilore',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.accent,
          surface: AppColors.background,
        ),
        scaffoldBackgroundColor: AppColors.background,
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}
