import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import 'package:one_cask/core/constants/app_strings.dart';

import '../../data/models/collection_item.dart';
import '../../data/repositories/collection_repository_impl.dart';
import '../../domain/repositories/collection_repository.dart';

part 'collection_event.dart';
part 'collection_state.dart';

class CollectionBloc extends Bloc<CollectionEvent, CollectionState> {
  CollectionBloc(this._repository) : super(CollectionInitial()) {
    on<CollectionStarted>(_onStarted);
    on<CollectionRefreshed>(_onRefreshed);
  }

  final CollectionRepository _repository;

  Future<void> _onStarted(CollectionStarted event, Emitter<CollectionState> emit) async {
    emit(CollectionLoading());
    List<CollectionItem> cached = [];
    try {
      cached = await _repository.getCached();
      if (cached.isNotEmpty) {
        emit(CollectionLoaded(items: cached, fromCache: true, offline: false, refreshing: true));
      }

      final remote = await _repository.fetchRemote();
      emit(CollectionLoaded(items: remote, fromCache: false, offline: false, refreshing: false));
    } on CollectionOfflineException {
      if (cached.isEmpty) {
        emit(const CollectionError(AppStrings.offlineError));
      } else {
        emit(CollectionLoaded(items: cached, fromCache: true, offline: true, refreshing: false));
      }
    } catch (_) {
      emit(const CollectionError(AppStrings.loadError));
    }
  }

  Future<void> _onRefreshed(CollectionRefreshed event, Emitter<CollectionState> emit) async {
    final current = state;
    final existing = current is CollectionLoaded ? current.items : <CollectionItem>[];

    emit(CollectionLoaded(
      items: existing,
      fromCache: current is CollectionLoaded ? current.fromCache : true,
      offline: false,
      refreshing: true,
    ));

    try {
      final remote = await _repository.fetchRemote();
      emit(CollectionLoaded(items: remote, fromCache: false, offline: false, refreshing: false));
    } on CollectionOfflineException {
      emit(CollectionLoaded(items: existing, fromCache: true, offline: true, refreshing: false));
    } catch (_) {
      emit(const CollectionError(AppStrings.refreshError));
    }
  }
}

