import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qride_app/features/auth/controllers/auth_controller.dart';
import 'package:qride_app/features/auth/screens/forgot_password_screen.dart';
import 'package:qride_app/features/auth/screens/register_screen.dart';
import 'package:qride_app/features/auth/widgets/auth_button.dart';
import 'package:qride_app/features/auth/widgets/auth_card_container.dart';
import 'package:qride_app/features/auth/widgets/auth_header.dart';
import 'package:qride_app/features/auth/widgets/auth_text_field.dart';
import 'package:qride_app/features/auth/widgets/background_shapes_painter.dart';
import 'package:qride_app/features/business_owner/screens/business_owner_home_screen.dart';
import 'package:qride_app/features/customer/screens/customer_home_screen.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    ref.listen(authControllerProvider, (_, next) {
      final profile = next.value;
      if (profile == null || !context.mounted) return;
      if (profile.role == 'business_owner') {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (_) => const BusinessOwnerHomeScreen()),
          (route) => false,
        );
      } else {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (_) => const CustomerHomeScreen()),
          (route) => false,
        );
      }
    });

    final authState = ref.watch(authControllerProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Stack(
        children: [
          Positioned.fill(
            child: CustomPaint(
              painter: BackgroundShapesPainter(isDark: isDark),
            ),
          ),
          SafeArea(
            child: LayoutBuilder(builder: (context, constraints) {
              return SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(
                  20,
                  14,
                  20,
                  14 + MediaQuery.of(context).viewInsets.bottom,
                ),
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: constraints.maxHeight - 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const SizedBox(height: 24),
                      Icon(
                        Icons.directions_car_filled_rounded,
                        color: Theme.of(context).colorScheme.primary,
                        size: 34,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'QRide',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
                      ),
                      const SizedBox(height: 28),
                      AuthCardContainer(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const AuthHeader(
                              title: 'Welcome Back',
                              subtitle: 'Good to see you again',
                            ),
                            const SizedBox(height: 24),
                            AuthTextField(
                              hintText: 'Email',
                              prefixIcon: Icons.email_outlined,
                              controller: emailController,
                            ),
                            const SizedBox(height: 14),
                            AuthTextField(
                              hintText: 'Password',
                              prefixIcon: Icons.lock_outline_rounded,
                              controller: passwordController,
                              obscureText: true,
                            ),
                            const SizedBox(height: 10),
                            Row(
                              children: [
                                const Spacer(),
                                TextButton(
                                  onPressed: () => Navigator.push(
                                    context,
                                    MaterialPageRoute(builder: (_) => const ForgotPasswordScreen()),
                                  ),
                                  child: const Text('Forgot password?'),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            AuthButton(
                              label: 'SIGN IN',
                              loading: authState.isLoading,
                              onPressed: () {
                                ref.read(authControllerProvider.notifier).login(
                                      email: emailController.text.trim(),
                                      password: passwordController.text,
                                    );
                              },
                            ),
                            const SizedBox(height: 18),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Text("Don't have an account? "),
                                GestureDetector(
                                  onTap: () => Navigator.push(
                                    context,
                                    MaterialPageRoute(builder: (_) => const RegisterScreen()),
                                  ),
                                  child: Text(
                                    'Sign up',
                                    style: TextStyle(
                                      color: Theme.of(context).colorScheme.primary,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                    ],
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}
