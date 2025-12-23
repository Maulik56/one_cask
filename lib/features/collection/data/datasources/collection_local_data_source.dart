import 'package:hive_flutter/hive_flutter.dart';

import '../models/collection_item.dart';

class CollectionLocalDataSource {
  CollectionLocalDataSource(this._box);

  final Box _box;
  static const _key = 'collection_items';

  Future<List<CollectionItem>> getItems() async {
    final cached = _box.get(_key);
    if (cached is List) {
      return cached.map((e) => CollectionItem.fromJson(Map<String, dynamic>.from(e as Map))).toList();
    }
    return [];
  }

  Future<void> saveItems(List<CollectionItem> items) async {
    await _box.put(_key, items.map((e) => e.toJson()).toList());
  }
}

