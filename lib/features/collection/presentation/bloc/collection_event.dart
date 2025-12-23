part of 'collection_bloc.dart';

abstract class CollectionEvent extends Equatable {
  const CollectionEvent();

  @override
  List<Object?> get props => [];
}

class CollectionStarted extends CollectionEvent {
  const CollectionStarted();
}

class CollectionRefreshed extends CollectionEvent {
  const CollectionRefreshed();
}

