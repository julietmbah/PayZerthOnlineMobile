import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:restart_app/restart_app.dart';

class AppController extends GetxController {
  var appType = AppType.MyApp.obs; // Observable to track the current app

  // Initialize by reading the last app from storage
  @override
  void onInit() {
    super.onInit();
    final box = GetStorage();
    String? lastAppString = box.read('lastApp') ?? AppType.MyApp.name;
    appType.value = AppTypeExtension.fromString(lastAppString);
  }

  // Method to switch apps and save the selection
  void switchApp(AppType newApp, [bool restart = true]) {
    final box = GetStorage();
    box.write('lastApp', newApp.name);
    if (!restart) {
      appType.value = newApp;
    } else {
      Restart.restartApp();
    }
  }
}

// Example function to switch between apps
void changeApp(AppType appType, [bool restart = true]) {
    final box = GetStorage();
   box.write('lastApp', appType.name).then((value) => Restart.restartApp(),);
}

enum AppType { MyApp, MyMerchantApp, MyAgentApp }

extension AppTypeExtension on AppType {
  String get name {
    switch (this) {
      case AppType.MyApp:
        return 'MyApp';
      case AppType.MyMerchantApp:
        return 'MyMerchantApp';
      case AppType.MyAgentApp:
        return 'MyAgentApp';
    }
  }

  // Factory to convert string back to enum
  static AppType fromString(String value) {
    switch (value) {
      case 'MyApp':
        return AppType.MyApp;
      case 'MyMerchantApp':
        return AppType.MyMerchantApp;
      case 'MyAgentApp':
        return AppType.MyAgentApp;
      default:
        return AppType.MyApp; // Default fallback
    }
  }
}
