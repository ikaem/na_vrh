import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:na_vrh/src/app_router.dart';
import 'package:na_vrh/src/core/theme/app_theme.dart';

class NaVrhApp extends ConsumerWidget {
  const NaVrhApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp.router(
      title: 'na_vrh',
      theme: AppTheme.light,
      routerConfig: ref.watch(appRouterProvider),
    );
  }
}
