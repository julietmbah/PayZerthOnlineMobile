import 'dart:async';

import 'package:qrpay/agentlib/language/language_controller.dart';
import 'package:qrpay/agentlib/utils/basic_screen_imports.dart';

class NavigatorPlug {
  StreamSubscription<bool>? _subscription;
  bool _timerStarted = false;

  void startListening({
    required int seconds,
    required VoidCallback onChanged,
  }) {
    _subscription =
        Get.find<AgentLanguageController>().isLoadingValue.stream.listen(
      (isLoading) {
        if (!_timerStarted) {
          _timerStarted = true;
          Timer(
            Duration(seconds: seconds),
            () {
              if (!Get.find<AgentLanguageController>().isLoadingValue.value) {
                _subscription?.cancel();
                onChanged();
              } else {
                _timerStarted = false;
              }
            },
          );
        }
      },
    );
  }

  void stopListening() {
    _subscription?.cancel();
  }
}
