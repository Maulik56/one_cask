import '../../../../core/services/connectivity_service.dart';
import '../../domain/repositories/collection_repository.dart';
import '../datasources/collection_local_data_source.dart';
import '../datasources/collection_remote_data_source.dart';
import '../models/collection_item.dart';

class CollectionRepositoryImpl implements CollectionRepository {
  CollectionRepositoryImpl({
    required CollectionLocalDataSource localDataSource,
    required CollectionRemoteDataSource remoteDataSource,
    required ConnectivityService connectivityService,
  })  : _localDataSource = localDataSource,
        _remoteDataSource = remoteDataSource,
        _connectivityService = connectivityService;

  final CollectionLocalDataSource _localDataSource;
  final CollectionRemoteDataSource _remoteDataSource;
  final ConnectivityService _connectivityService;

  @override
  Future<List<CollectionItem>> getCached() => _localDataSource.getItems();

  @override
  Future<List<CollectionItem>> fetchRemote() async {
    final connected = await _connectivityService.hasConnection;
    if (!connected) {
      throw const CollectionOfflineException();
    }
    final items = await _remoteDataSource.fetch();
    await _localDataSource.saveItems(items);
    return items;
  }

  @override
  Future<void> cacheItems(List<CollectionItem> items) => _localDataSource.saveItems(items);
}

class CollectionOfflineException implements Exception {
  const CollectionOfflineException();
}

