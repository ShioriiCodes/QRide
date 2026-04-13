import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qride_app/features/auth/controllers/auth_controller.dart';
import 'package:qride_app/features/auth/screens/login_screen.dart';
import 'package:qride_app/features/auth/widgets/auth_button.dart';
import 'package:qride_app/features/auth/widgets/auth_card_container.dart';
import 'package:qride_app/features/auth/widgets/auth_header.dart';
import 'package:qride_app/features/auth/widgets/auth_text_field.dart';
import 'package:qride_app/features/auth/widgets/background_shapes_painter.dart';
import 'package:qride_app/features/business_owner/screens/business_owner_home_screen.dart';
import 'package:qride_app/features/customer/screens/customer_home_screen.dart';

class RegisterScreen extends ConsumerStatefulWidget {
  const RegisterScreen({super.key});

  @override
  ConsumerState<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends ConsumerState<RegisterScreen> {
  final fullNameController = TextEditingController();
  final phoneController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  String role = 'customer';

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
          Positioned.fill(child: CustomPaint(painter: BackgroundShapesPainter(isDark: isDark))),
          SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(
                20,
                16,
                20,
                16 + MediaQuery.of(context).viewInsets.bottom,
              ),
              child: AuthCardContainer(
                child: Column(
                  children: [
                    const AuthHeader(
                      title: 'Create Account',
                      subtitle: 'Set up your QRide account',
                    ),
                    const SizedBox(height: 22),
                    AuthTextField(
                      hintText: 'Full Name',
                      prefixIcon: Icons.person_outline_rounded,
                      controller: fullNameController,
                    ),
                    const SizedBox(height: 12),
                    AuthTextField(
                      hintText: 'Phone Number',
                      prefixIcon: Icons.phone_outlined,
                      controller: phoneController,
                    ),
                    const SizedBox(height: 12),
                    AuthTextField(
                      hintText: 'Email',
                      prefixIcon: Icons.email_outlined,
                      controller: emailController,
                    ),
                    const SizedBox(height: 12),
                    AuthTextField(
                      hintText: 'Password',
                      prefixIcon: Icons.lock_outline_rounded,
                      controller: passwordController,
                      obscureText: true,
                    ),
                    const SizedBox(height: 12),
                    AuthTextField(
                      hintText: 'Confirm Password',
                      prefixIcon: Icons.lock_outline_rounded,
                      controller: confirmPasswordController,
                      obscureText: true,
                    ),
                    const SizedBox(height: 14),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Select Role',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
                      ),
                    ),
                    const SizedBox(height: 8),
                    SegmentedButton<String>(
                      segments: const [
                        ButtonSegment(value: 'customer', label: Text('Customer')),
                        ButtonSegment(value: 'business_owner', label: Text('Business Owner')),
                      ],
                      selected: {role},
                      onSelectionChanged: (selection) => setState(() => role = selection.first),
                    ),
                    const SizedBox(height: 18),
                    AuthButton(
                      label: 'SIGN UP',
                      loading: authState.isLoading,
                      onPressed: () {
                        if (passwordController.text != confirmPasswordController.text) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Passwords do not match.')),
                          );
                          return;
                        }
                        ref.read(authControllerProvider.notifier).register(
                              fullName: fullNameController.text.trim(),
                              phone: phoneController.text.trim(),
                              email: emailController.text.trim(),
                              password: passwordController.text,
                              role: role,
                            );
                      },
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text('Already have an account? '),
                        GestureDetector(
                          onTap: () => Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (_) => const LoginScreen()),
                          ),
                          child: Text(
                            'Sign in',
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
            ),
          ),
        ],
      ),
    );
  }
}
