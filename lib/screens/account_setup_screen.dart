import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_application_5/controllers/account_setup_controller.dart';
import 'package:flutter_application_5/core/theme/trip_mate_theme.dart';
import 'package:flutter_application_5/widgets/step_progress_bar.dart';

class AccountSetupScreen extends StatelessWidget {
  final VoidCallback onNext;
  final VoidCallback onBack;
  final VoidCallback onSignIn;

  AccountSetupScreen({
    super.key,
    required this.onNext,
    required this.onBack,
    required this.onSignIn,
  });

  final AccountSetupController controller = Get.put(AccountSetupController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: TripMateTheme.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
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
                  Expanded(child: StepProgressBar(current: 2, total: 4)),
                ],
              ),
              const SizedBox(height: 32),

              // Logo
              Center(
                child: Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    color: TripMateTheme.primary.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.explore,
                    color: TripMateTheme.primary,
                    size: 32,
                  ),
                ),
              ),
              const SizedBox(height: 20),

              const Center(
                child: Text(
                  'Create your Account',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                    color: TripMateTheme.textDark,
                  ),
                ),
              ),
              const SizedBox(height: 32),

              // Full Name
              const _FieldLabel(label: 'Full Name'),
              TextField(
                controller: controller.nameCtrl,
                decoration: const InputDecoration(
                  hintText: 'Enter your name',
                  prefixIcon: Icon(
                    Icons.person_outline,
                    size: 18,
                    color: Color(0xFFAAAAAA),
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Phone
              const _FieldLabel(label: 'Phone Number'),
              TextField(
                controller: controller.phoneCtrl,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(
                  hintText: '7X XXX XXXX',
                  prefixIcon: Icon(
                    Icons.phone_outlined,
                    size: 18,
                    color: Color(0xFFAAAAAA),
                  ),
                  prefixText: '+962  ',
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'Verified locals get priority support via WhatsApp.',
                style: TextStyle(fontSize: 11, color: TripMateTheme.textMuted),
              ),
              const SizedBox(height: 16),

              // Email
              Row(
                children: [
                  const _FieldLabel(label: 'Email Address'),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF0F0F0),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Text(
                      'OPTIONAL',
                      style: TextStyle(
                        fontSize: 9,
                        fontWeight: FontWeight.w600,
                        color: TripMateTheme.textMuted,
                      ),
                    ),
                  ),
                ],
              ),
              TextField(
                controller: controller.emailCtrl,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  hintText: 'your@email.com',
                  prefixIcon: Icon(
                    Icons.email_outlined,
                    size: 18,
                    color: Color(0xFFAAAAAA),
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Safety badges
              Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    _SafetyBadge(icon: Icons.verified, label: 'JTB Certified'),
                    SizedBox(width: 12),
                    _SafetyBadge(
                      icon: Icons.lock_outline,
                      label: 'Secure Data',
                    ),
                    SizedBox(width: 12),
                    _SafetyBadge(
                      icon: Icons.shield_outlined,
                      label: 'Insured Trips',
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: onNext,
                  child: const Text('Create Account  →'),
                ),
              ),
              const SizedBox(height: 12),
              Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      'Already have an account?',
                      style: TextStyle(
                        fontSize: 14,
                        color: TripMateTheme.textMuted,
                      ),
                    ),
                    TextButton(
                      onPressed: onSignIn,
                      child: const Text(
                        'Sign In',
                        style: TextStyle(
                          color: TripMateTheme.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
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

class _SafetyBadge extends StatelessWidget {
  final IconData icon;
  final String label;
  const _SafetyBadge({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 13, color: TripMateTheme.textMuted),
        const SizedBox(width: 4),
        Text(
          label,
          style: const TextStyle(fontSize: 11, color: TripMateTheme.textMuted),
        ),
      ],
    );
  }
}
