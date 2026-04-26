import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_application_5/controllers/permissions_controller.dart';
import 'package:flutter_application_5/core/theme/trip_mate_theme.dart';
import 'package:flutter_application_5/widgets/step_progress_bar.dart';

class PermissionsScreen extends StatelessWidget {
  final VoidCallback onNext;
  final VoidCallback onBack;

  PermissionsScreen({
    super.key,
    required this.onNext,
    required this.onBack,
  });

  final PermissionsController controller = Get.put(PermissionsController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: TripMateTheme.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),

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
                  Expanded(child: StepProgressBar(current: 3, total: 4)),
                ],
              ),
              const SizedBox(height: 32),

              const Text(
                'Finalizing Setup',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w800,
                  color: TripMateTheme.textDark,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Personalize your experience to get the most out of your Jordanian journey.',
                style: TextStyle(
                  fontSize: 14,
                  color: TripMateTheme.textMuted,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 24),

              const Text(
                'REQUIRED PERMISSIONS',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.8,
                  color: TripMateTheme.textMuted,
                ),
              ),
              const SizedBox(height: 12),

              Obx(() => _PermissionTile(
                    icon: Icons.location_on,
                    title: 'GPS & Location Services',
                    subtitle:
                        'Necessary for real-time navigation to Petra, Wadi Rum, and local sites.',
                    value: controller.gpsEnabled.value,
                    onChanged: controller.toggleGps,
                  )),
              const SizedBox(height: 10),
              Obx(() => _PermissionTile(
                    icon: Icons.notifications_active,
                    title: 'Smart Notifications',
                    subtitle:
                        'Get alerts for flight changes, booking confirmations, and events.',
                    value: controller.notifEnabled.value,
                    onChanged: controller.toggleNotif,
                  )),
              const SizedBox(height: 20),

              // Quick Pro Tip
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: TripMateTheme.primary.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: TripMateTheme.primary.withOpacity(0.2),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Text('✨', style: TextStyle(fontSize: 14)),
                        const SizedBox(width: 6),
                        const Text(
                          'QUICK PRO-TIP',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: TripMateTheme.primary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      '"Your safety is our priority. All local vendors on TripMate are vetted and GPS-verified for authenticity."',
                      style: TextStyle(
                        fontSize: 13,
                        color: TripMateTheme.textDark,
                        fontStyle: FontStyle.italic,
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const _ProTipRow(
                      icon: Icons.local_hospital_outlined,
                      text:
                          'Enable location to find 50+ emergency medical centers nearby.',
                    ),
                    const SizedBox(height: 4),
                    const _ProTipRow(
                      icon: Icons.event,
                      text:
                          'Turn on alerts to never miss the Jerash Festival schedule.',
                    ),
                  ],
                ),
              ),

              const Spacer(),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: onNext,
                  child: const Text('Finish Setup  →'),
                ),
              ),
              const SizedBox(height: 10),
              Center(
                child: Text(
                  'By finishing setup, you agree to our Terms of Service and Privacy Policy.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 11,
                    color: TripMateTheme.textMuted.withOpacity(0.7),
                  ),
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}

class _PermissionTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  const _PermissionTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFEEEEEE)),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: value
                  ? TripMateTheme.primary.withOpacity(0.1)
                  : const Color(0xFFF5F5F5),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              icon,
              color: value ? TripMateTheme.primary : TripMateTheme.textMuted,
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: TripMateTheme.textDark,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 12,
                    color: TripMateTheme.textMuted,
                    height: 1.3,
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: TripMateTheme.primary,
          ),
        ],
      ),
    );
  }
}

class _ProTipRow extends StatelessWidget {
  final IconData icon;
  final String text;
  const _ProTipRow({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 13, color: TripMateTheme.primary),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 12,
              color: TripMateTheme.textMuted,
              height: 1.4,
            ),
          ),
        ),
      ],
    );
  }
}
