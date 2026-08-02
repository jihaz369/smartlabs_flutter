import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'theme/cyber_theme.dart';
import 'pages/dashboard/dashboard_page.dart';
import 'core/plugins/plugin_manager.dart';
import 'database/database.dart';
import 'services/updater_service.dart';

class SmartLabApp extends StatelessWidget {
  const SmartLabApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider(create: (_) => AppDatabase()),
        RepositoryProvider(create: (_) => PluginManager()),
        RepositoryProvider(create: (_) => UpdaterService()),
      ],
      child: MaterialApp(
        title: 'SmartLab AI Ultimate',
        debugShowCheckedModeBanner: false,
        theme: CyberTheme.lightTheme,
        darkTheme: CyberTheme.darkTheme,
        themeMode: ThemeMode.dark,
        home: const DashboardPage(),
      ),
    );
  }
}
