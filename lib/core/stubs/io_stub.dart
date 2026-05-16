// Web stub for dart:io
// ignore_for_file: unused_element

void exit(int code) {}

class ServerSocket {
  static Future<ServerSocket> bind(address, int port) async =>
      throw UnimplementedError();
  void listen(void Function(Socket event)? onData) {}
  void close() {}
}

class Socket {
  void listen(void Function(dynamic event)? onData) {}
  void destroy() {}
}

class Platform {
  static bool get isWindows => false;
  static bool get isMacOS => false;
  static bool get isLinux => false;
  static bool get isAndroid => false;
  static bool get isIOS => false;
}
