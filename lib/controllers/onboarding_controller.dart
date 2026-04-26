import 'package:get/get.dart';

class OnboardingController extends GetxController {
  final currentScreen = 0.obs;
  
  // Total screens minus 1 (index 0 to 3)
  final int totalScreens = 4;

  void next() {
    if (currentScreen.value < totalScreens - 1) {
      currentScreen.value++;
    }
  }

  void back() {
    if (currentScreen.value > 0) {
      currentScreen.value--;
    }
  }

  void goToLogin() {
    currentScreen.value = 3; // Index of LoginScreen
  }

  void goToAccountSetup() {
    currentScreen.value = 1; // Index of AccountSetupScreen
  }
}
