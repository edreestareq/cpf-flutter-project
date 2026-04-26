import 'package:get/get.dart';

class PermissionsController extends GetxController {
  final gpsEnabled = true.obs;
  final notifEnabled = true.obs;

  void toggleGps(bool value) => gpsEnabled.value = value;
  void toggleNotif(bool value) => notifEnabled.value = value;
}
