import 'package:flutter/services.dart' show rootBundle;

import '../../../../core/config/app_assets.dart';
import '../models/collection_item.dart';

class CollectionRemoteDataSource {
  Future<List<CollectionItem>> fetch() async {
    final raw = await rootBundle.loadString(AppAssets.collectionData);
    return CollectionItem.listFromJson(raw);
  }
}

