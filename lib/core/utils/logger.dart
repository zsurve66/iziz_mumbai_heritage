class Logger {
  static void log(String message) {
    // ignore: avoid_print
    print('[LOG] $message');
  }

  static void error(String message, [Object? error]) {
    // ignore: avoid_print
    print('[ERROR] $message ${error ?? ''}');
  }
}
