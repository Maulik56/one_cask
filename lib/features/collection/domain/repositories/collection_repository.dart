import '../../data/models/collection_item.dart';

abstract class CollectionRepository {
  Future<List<CollectionItem>> getCached();

  Future<List<CollectionItem>> fetchRemote();

  Future<void> cacheItems(List<CollectionItem> items);
}

