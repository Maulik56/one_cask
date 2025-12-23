import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'core/routes/app_router.dart';
import 'core/constants/app_strings.dart';
import 'core/services/connectivity_service.dart';
import 'core/services/hive_storage.dart';
import 'core/theme/app_theme.dart';
import 'features/auth/bloc/auth_bloc.dart';
import 'features/collection/data/datasources/collection_local_data_source.dart';
import 'features/collection/data/datasources/collection_remote_data_source.dart';
import 'features/collection/data/repositories/collection_repository_impl.dart';
import 'features/collection/domain/repositories/collection_repository.dart';
import 'features/collection/presentation/bloc/collection_bloc.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await HiveStorage.init();

  final connectivity = ConnectivityService();
  final collectionRepository = CollectionRepositoryImpl(
    localDataSource: CollectionLocalDataSource(HiveStorage.collectionBox),
    remoteDataSource: CollectionRemoteDataSource(),
    connectivityService: connectivity,
  );

  runApp(OneCaskApp(collectionRepository: collectionRepository));
}

class OneCaskApp extends StatelessWidget {
  OneCaskApp({super.key, required this.collectionRepository}) : _router = buildRouter();

  final CollectionRepository collectionRepository;
  final GoRouter _router;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthBloc>(create: (_) => AuthBloc()..add(const AuthStarted())),
        BlocProvider<CollectionBloc>(create: (_) => CollectionBloc(collectionRepository)),
      ],
      child: MaterialApp.router(
        title: AppStrings.appTitle,
        debugShowCheckedModeBanner: false,
        theme: buildAppTheme(),
        routerConfig: _router,
      ),
    );
  }
}
