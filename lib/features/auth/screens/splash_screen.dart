import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qride_app/core/services/app_launch_service.dart';
import 'package:qride_app/features/auth/controllers/auth_controller.dart';
import 'package:qride_app/features/auth/screens/login_screen.dart';
import 'package:qride_app/features/auth/screens/welcome_screen.dart';
import 'package:qride_app/features/business_owner/screens/business_owner_home_screen.dart';
import 'package:qride_app/features/customer/screens/customer_home_screen.dart';

class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  bool _routed = false;

  @override
  void initState() {
    super.initState();
    Future<void>.delayed(const Duration(milliseconds: 900), _routeNext);
  }

  Future<void> _routeNext() async {
    if (_routed || !mounted) return;
    final isFirstLaunch = await AppLaunchService.isFirstLaunch();
    await AppLaunchService.markLaunched();

    final authState = ref.read(authControllerProvider);
    final profile = authState.value;
    Widget target;
    if (profile != null && profile.role == 'business_owner') {
      target = const BusinessOwnerHomeScreen();
    } else if (profile != null) {
      target = const CustomerHomeScreen();
    } else {
      target = isFirstLaunch ? const WelcomeScreen() : const LoginScreen();
    }

    if (!mounted) return;
    _routed = true;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => target),
    );
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(authControllerProvider, (_, next) {
      if (next.isLoading) return;
      _routeNext();
    });

    return const Scaffold(
      body: Center(
        child: CircularProgressIndicator(),
      ),
    );
  }
}
