import 'package:cryptocurrency/src/core/utils/state/theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:cryptocurrency/src/core/theme/app_theme.dart';
import 'package:cryptocurrency/src/feactures/home/presentation/screens/home_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() => runApp(ProviderScope(child: const App()));

class App extends ConsumerStatefulWidget {
  const App({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _AppState();
}

class _AppState extends ConsumerState<App> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme:ref.watch(isDarkModeProvider)? AppTheme.dark:AppTheme.light,
      home: HomeScreen(),
    );
  }
}
