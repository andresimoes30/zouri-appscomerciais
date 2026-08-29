import 'package:get/get.dart';
import 'package:zouri_appscomerciais/check_connection/network_controller.dart';

class DependencyInjection {
  static void init() {
      Get.put<NetworkController>(NetworkController(),permanent: true);
  }
}