import 'package:qrpay/backend/local_storage/local_storage.dart';
import 'package:qrpay/routes/routes.dart';
import 'package:qrpay/utils/basic_screen_imports.dart';

class AuthMiddleware extends GetMiddleware {
  @override
  RouteSettings? redirect(String? route) {
    final token = LocalStorages.getToken();
    if (token == null || token.isEmpty) {
      return const RouteSettings(name: Routes.signInScreen);
    }
    return null;
  }
}
