part of 'collection_bloc.dart';

abstract class CollectionState extends Equatable {
  const CollectionState();

  @override
  List<Object?> get props => [];
}

class CollectionInitial extends CollectionState {}

class CollectionLoading extends CollectionState {}

class CollectionLoaded extends CollectionState {
  const CollectionLoaded({
    required this.items,
    required this.fromCache,
    required this.offline,
    required this.refreshing,
  });

  final List<CollectionItem> items;
  final bool fromCache;
  final bool offline;
  final bool refreshing;

  @override
  List<Object?> get props => [items, fromCache, offline, refreshing];
}

class CollectionError extends CollectionState {
  const CollectionError(this.message);
  final String message;

  @override
  List<Object?> get props => [message];
}

