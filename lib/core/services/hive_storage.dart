import 'package:hive_flutter/hive_flutter.dart';

class HiveStorage {
  static const _appBox = 'app_box';
  static const _collectionBox = 'collection_box';

  static Box? _app;
  static Box? _collection;

  static Future<void> init() async {
    await Hive.initFlutter();
    _app = await Hive.openBox(_appBox);
    _collection = await Hive.openBox(_collectionBox);
  }

  static Box get appBox => _app!;
  static Box get collectionBox => _collection!;
}

