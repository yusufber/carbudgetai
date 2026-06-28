import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'core/theme.dart';
import 'ui/screens/login_screen.dart';
import 'ui/screens/main_wrapper.dart';
import 'providers/auth_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  
  runApp(
    const ProviderScope(
      child: CarBudgetApp(),
    ),
  );
}

class CarBudgetApp extends ConsumerWidget {
  const CarBudgetApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Use authStateProvider instead of authProvider
    final authState = ref.watch(authStateProvider);

    return MaterialApp(
      title: 'CarBudgetAI',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: authState != null
          ? const MainWrapper()
          : const LoginScreen(),
    );
  }
}
