import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qride_app/features/auth/controllers/auth_controller.dart';
import 'package:qride_app/features/auth/widgets/auth_button.dart';
import 'package:qride_app/features/auth/widgets/auth_card_container.dart';
import 'package:qride_app/features/auth/widgets/auth_header.dart';
import 'package:qride_app/features/auth/widgets/auth_text_field.dart';
import 'package:qride_app/features/auth/widgets/background_shapes_painter.dart';

class ForgotPasswordScreen extends ConsumerStatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  ConsumerState<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends ConsumerState<ForgotPasswordScreen> {
  final emailController = TextEditingController();
  bool isSending = false;

  @override
  Widget build(BuildContext context) {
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
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const AuthHeader(
                      title: 'Forgot Password',
                      subtitle: 'Enter your email to receive a reset link',
                    ),
                    const SizedBox(height: 22),
                    AuthTextField(
                      hintText: 'Email',
                      prefixIcon: Icons.email_outlined,
                      controller: emailController,
                    ),
                    const SizedBox(height: 16),
                    AuthButton(
                      label: 'SEND RESET LINK',
                      loading: isSending,
                      onPressed: () async {
                        setState(() => isSending = true);
                        try {
                          await ref
                              .read(authControllerProvider.notifier)
                              .sendPasswordResetEmail(emailController.text);
                          if (!context.mounted) return;
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Password reset link sent to your email.')),
                          );
                          Navigator.pop(context);
                        } catch (e) {
                          if (!context.mounted) return;
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Failed to send reset link: $e')),
                          );
                        } finally {
                          if (mounted) setState(() => isSending = false);
                        }
                      },
                    ),
                    const SizedBox(height: 10),
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Back to Sign In'),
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
