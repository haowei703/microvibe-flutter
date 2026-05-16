import 'package:hive/hive.dart';
import 'package:injectable/injectable.dart';

@module
abstract class StorageModule {
  @preResolve
  @Named('storageBox')
  @lazySingleton
  Future<Box<dynamic>> get storageBox async {
    return await Hive.openBox('microvibe_storage_box');
  }
}
