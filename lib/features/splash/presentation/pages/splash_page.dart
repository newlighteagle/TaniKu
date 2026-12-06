import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../../auth/presentation/bloc/auth_event.dart';
import '../../../auth/presentation/bloc/auth_state.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    _start();
  }

  Future<void> _start() async {
    final authBloc = context.read<AuthBloc>()..add(AuthCheckRequested());
    await Future.delayed(const Duration(seconds: 2));
    var state = authBloc.state;
    if (state is AuthInitial || state is AuthLoading) {
      state = await authBloc.stream.firstWhere(
        (s) => s is Authenticated || s is Unauthenticated,
      );
    }
    if (!mounted) return;
    context.go(state is Authenticated ? '/home' : '/onboarding');
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colors.primary,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.eco, size: 96, color: colors.onPrimary),
            const SizedBox(height: 16),
            Text(
              'TaniKu',
              style: TextStyle(
                fontSize: 36,
                fontWeight: FontWeight.bold,
                color: colors.onPrimary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Teman bertani Anda',
              style: TextStyle(fontSize: 16, color: colors.onPrimary),
            ),
          ],
        ),
      ),
    );
  }
}
