import 'package:flutter/material.dart';
import 'package:qride_app/core/theme/app_theme.dart';
import 'package:qride_app/features/auth/screens/login_screen.dart';
import 'package:qride_app/features/auth/screens/register_screen.dart';
import 'package:qride_app/features/auth/widgets/background_shapes_painter.dart';
import 'package:qride_app/shared/widgets/app_button.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: CustomPaint(painter: BackgroundShapesPainter(isDark: isDark)),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 12),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppTheme.brandBlue.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Icon(Icons.local_taxi_rounded, color: AppTheme.brandBlue, size: 28),
                    ),
                  ),
                  const SizedBox(height: 26),
                  Text(
                    'Welcome to QRide',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Book rides and deliveries in Alfonso XIII quickly and safely.',
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                  const Spacer(),
                  AppButton(
                    label: 'Login',
                    onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const LoginScreen())),
                  ),
                  const SizedBox(height: 12),
                  AppButton(
                    label: 'Create Account',
                    variant: AppButtonVariant.outline,
                    onPressed: () =>
                        Navigator.push(context, MaterialPageRoute(builder: (_) => const RegisterScreen())),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
