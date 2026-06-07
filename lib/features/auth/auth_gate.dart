import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/theme/app_theme.dart';
import '../../core/router/app_router.dart';
import 'auth_providers.dart';

class AuthGate extends ConsumerWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final auth = ref.watch(authInitProvider);

    return auth.when(
      data: (_) => MaterialApp.router(
        title: 'Mystery',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.dark,
        routerConfig: appRouter,
      ),
      loading: () => const _SplashScreen(),
      error: (_, _) => MaterialApp(
        theme: AppTheme.dark,
        home: Scaffold(
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.wifi_off, size: 48, color: AppColors.warning),
                const SizedBox(height: 16),
                Text('Sem conexão', style: AppTextStyles.subtitle),
                const SizedBox(height: 8),
                Text(
                  'Verifique sua internet e tente novamente.',
                  style: AppTextStyles.body.copyWith(color: AppColors.onSurface),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SplashScreen extends StatelessWidget {
  const _SplashScreen();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: AppTheme.dark,
      home: Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Mystery',
                style: AppTextStyles.title.copyWith(
                  color: AppColors.secondary,
                  fontSize: 48,
                  letterSpacing: 4,
                ),
              ),
              const SizedBox(height: 32),
              SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: AppColors.secondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
