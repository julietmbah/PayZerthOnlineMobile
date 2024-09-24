import 'package:logger/logger.dart';

logger(Type type) => Logger();
var prettyPrinter = PrettyPrinter();

class CustomPrinter extends LogPrinter {
  final String className;
  CustomPrinter(this.className);
  @override
  List<String> log(LogEvent event) {
    final color = prettyPrinter.levelColors?[event.level];
    final emoji = prettyPrinter.levelEmojis?[event.level];
    final message = event.message;

    return [color != null ? color('$emoji $className : $message') : ''];
  }
}
