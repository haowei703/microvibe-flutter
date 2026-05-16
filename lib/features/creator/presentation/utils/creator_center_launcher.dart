import 'package:flutter/foundation.dart';
import 'package:url_launcher/url_launcher.dart';

class CreatorCenterLauncher {
  static void launch() {
    String url;
    if (kIsWeb) {
      final base = Uri.base.toString();
      final origin = base.split('#').first;
      url = origin.endsWith('/')
          ? '$origin#/creator-center'
          : '$origin/#/creator-center';
    } else {
      // 桌面端默认跳转到本地调试地址或预设地址
      url = 'http://localhost:8080/#/creator-center';
    }
    launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
  }
}
