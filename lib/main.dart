import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'services/hive_service.dart';
import 'viewmodels/forestpro_viewmodel.dart';
import 'views/login_screen.dart';
import 'utils/colors.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final box = await HiveService.initAndOpenBox();

  runApp(
    ChangeNotifierProvider(
      create: (_) => ForestProViewModel(box),
      child: const ForestProApp(),
    ),
  );
}

class ForestProApp extends StatelessWidget {
  const ForestProApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FORESTPRO',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: ForestProColors.primary),
        scaffoldBackgroundColor: ForestProColors.background,
        appBarTheme: const AppBarTheme(
          backgroundColor: ForestProColors.primary,
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
      ),
      home: const LicenseLoginScreen(),
    );
  }
}
