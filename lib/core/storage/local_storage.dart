import 'package:hive_flutter/hive_flutter.dart';
import '../constants/app_constants.dart';

class LocalStorage {
  static Future<void> init() async {
    await Hive.initFlutter();
    await Hive.openBox(AppConstants.hiveCartBox);
    await Hive.openBox(AppConstants.hiveAppSettingsBox);
    await Hive.openBox(AppConstants.hiveServicesBox);
  }

  static Box get cartBox => Hive.box(AppConstants.hiveCartBox);
  static Box get settingsBox => Hive.box(AppConstants.hiveAppSettingsBox);
  static Box get servicesBox => Hive.box(AppConstants.hiveServicesBox);
}
