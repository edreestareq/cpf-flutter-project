import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_application_5/controllers/onboarding_controller.dart';
import 'package:flutter_application_5/screens/gps_trust_screen.dart';
import 'package:flutter_application_5/screens/account_setup_screen.dart';
import 'package:flutter_application_5/screens/permissions_screen.dart';
import 'package:flutter_application_5/screens/login_screen.dart';
import 'package:flutter_application_5/main.dart';

class OnboardingFlow extends StatelessWidget {
  OnboardingFlow({super.key});

  final OnboardingController controller = Get.put(OnboardingController());

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final screens = [
        GPSTrustScreen(onNext: controller.next),
        AccountSetupScreen(
          onNext: controller.next,
          onBack: controller.back,
          onSignIn: controller.goToLogin,
        ),
        PermissionsScreen(
          onNext: () => Get.offAll(() => MainLayout()),
          onBack: controller.back,
        ),
        LoginScreen(
          onNext: () => Get.offAll(() => MainLayout()),
          onBack: controller.back,
          onCreateAccount: controller.goToAccountSetup,
        ),
      ];

      return AnimatedSwitcher(
        duration: const Duration(milliseconds: 350),
        transitionBuilder: (child, animation) => SlideTransition(
          position: Tween<Offset>(begin: const Offset(1, 0), end: Offset.zero)
              .animate(
                CurvedAnimation(parent: animation, curve: Curves.easeOutCubic),
              ),
          child: child,
        ),
        child: KeyedSubtree(
          key: ValueKey(controller.currentScreen.value),
          child: screens[controller.currentScreen.value.clamp(0, screens.length - 1)],
        ),
      );
    });
  }
}
