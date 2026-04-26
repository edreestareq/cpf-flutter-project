import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_application_5/controllers/login_controller.dart';
import 'package:flutter_application_5/core/theme/trip_mate_theme.dart';
import 'package:flutter_application_5/widgets/step_progress_bar.dart';

class LoginScreen extends StatelessWidget {
  final VoidCallback onNext;
  final VoidCallback onBack;
  final VoidCallback onCreateAccount;

  LoginScreen({
    super.key,
    required this.onNext,
    required this.onBack,
    required this.onCreateAccount,
  });

  final LoginController controller = Get.put(LoginController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: TripMateTheme.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 16),
              // Header row
              Row(
                children: [
                  GestureDetector(
                    onTap: onBack,
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        border: Border.all(color: const Color(0xFFE5E5E5)),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(Icons.arrow_back_ios_new, size: 16),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(child: StepProgressBar(current: 4, total: 4)),
                ],
              ),
              const SizedBox(height: 20),

              // Logo
              Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  color: TripMateTheme.primary.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.explore,
                  color: TripMateTheme.primary,
                  size: 36,
                ),
              ),
              const SizedBox(height: 16),

              const Text(
                'Welcome Back',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                  color: TripMateTheme.textDark,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Start your Jordanian adventure with\ntrusted local guides.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  color: TripMateTheme.textMuted,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 36),

              // Email
              const Align(
                alignment: Alignment.centerLeft,
                child: _FieldLabel(label: 'Email Address'),
              ),
              TextField(
                controller: controller.emailCtrl,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  hintText: 'name@example.com',
                  prefixIcon: Icon(
                    Icons.email_outlined,
                    size: 18,
                    color: Color(0xFFAAAAAA),
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Password
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const _FieldLabel(label: 'Password'),
                  TextButton(
                    onPressed: () {},
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.zero,
                      minimumSize: Size.zero,
                    ),
                    child: const Text(
                      'Forgot?',
                      style: TextStyle(
                        fontSize: 13,
                        color: TripMateTheme.primary,
                      ),
                    ),
                  ),
                ],
              ),
              Obx(() => TextField(
                    controller: controller.passCtrl,
                    obscureText: controller.obscure.value,
                    decoration: InputDecoration(
                      hintText: '••••••••',
                      prefixIcon: const Icon(
                        Icons.lock_outline,
                        size: 18,
                        color: Color(0xFFAAAAAA),
                      ),
                      suffixIcon: IconButton(
                        icon: Icon(
                          controller.obscure.value
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                          size: 18,
                          color: const Color(0xFFAAAAAA),
                        ),
                        onPressed: controller.toggleObscure,
                      ),
                    ),
                  )),
              const SizedBox(height: 24),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: onNext,
                  child: const Text('Sign In  →'),
                ),
              ),
              const SizedBox(height: 20),

              // OR divider
              Row(
                children: [
                  Expanded(child: Divider(color: Colors.grey.shade200)),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 12),
                    child: Text(
                      'OR CONTINUE WITH',
                      style: TextStyle(
                        fontSize: 11,
                        color: TripMateTheme.textMuted,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                  Expanded(child: Divider(color: Colors.grey.shade200)),
                ],
              ),
              const SizedBox(height: 16),

              // Social buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  _SocialButton(icon: Icons.g_mobiledata, label: 'Google'),
                  SizedBox(width: 12),
                  _SocialButton(icon: Icons.apple, label: 'Apple'),
                  SizedBox(width: 12),
                  _SocialButton(icon: Icons.facebook, label: 'Facebook'),
                ],
              ),
              const SizedBox(height: 24),

              // Create account
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "Don't have an account?",
                    style: TextStyle(
                      fontSize: 14,
                      color: TripMateTheme.textMuted,
                    ),
                  ),
                  TextButton(
                    onPressed: onCreateAccount,
                    child: const Text(
                      'Create one',
                      style: TextStyle(
                        color: TripMateTheme.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),

              // Guest
              TextButton(
                onPressed: onNext,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Text(
                      'Continue as Guest',
                      style: TextStyle(
                        fontSize: 14,
                        color: TripMateTheme.textMuted,
                      ),
                    ),
                    SizedBox(width: 4),
                    Icon(
                      Icons.arrow_forward_ios,
                      size: 12,
                      color: TripMateTheme.textMuted,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 8),
              Text(
                'By signing in, you agree to our Terms of Service and Privacy Policy.\nAll vendors are vetted for your safety.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 10,
                  color: TripMateTheme.textMuted.withOpacity(0.6),
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}

class _FieldLabel extends StatelessWidget {
  final String label;
  const _FieldLabel({required this.label});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: TripMateTheme.textDark,
        ),
      ),
    );
  }
}

class _SocialButton extends StatelessWidget {
  final IconData icon;
  final String label;
  const _SocialButton({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 70,
      height: 48,
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFE5E5E5)),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(icon, size: 24, color: TripMateTheme.textDark),
    );
  }
}
