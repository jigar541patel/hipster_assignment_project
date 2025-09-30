import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hipster_assignment_project/shared/utils/routes.dart';
import 'package:hipster_assignment_project/shared/utils/strings.dart';

void main() {
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);
    return MaterialApp.router(
      title: strAppName,
      theme: ThemeData.dark(),
      routerConfig: router,
    );
  }
}
