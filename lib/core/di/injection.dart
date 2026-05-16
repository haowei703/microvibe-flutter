import 'package:get_it/get_it.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:injectable/injectable.dart';
import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';
import 'package:microvibe/features/message/data/models/local_chat_conversation.dart';
import 'package:microvibe/features/message/data/models/local_chat_message.dart';
import 'injection.config.dart';

final getIt = GetIt.instance;

@InjectableInit(
  initializerName: 'init',
  preferRelativeImports: true,
  asExtension: true,
)
Future<void> configureDependencies() async {
  // 初始化 hive (Web 不需要路径)
  if (kIsWeb) {
    await Hive.initFlutter();
  } else {
    final appSupportDir = await getApplicationSupportDirectory();
    await Hive.initFlutter(appSupportDir.path);
  }

  Hive.registerAdapter(LocalChatConversationAdapter());
  Hive.registerAdapter(LocalChatMessageAdapter());

  await getIt.init();
}
