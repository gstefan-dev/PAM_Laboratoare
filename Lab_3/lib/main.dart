import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'cubits/favorites/favorites_cubit.dart';
import 'cubits/home/home_cubit.dart';
import 'data/store_repository.dart';
import 'screens/home/home_screen.dart';

void main() => runApp(GemStoreApp(repository: StoreRepository()));

class GemStoreApp extends StatelessWidget {
  final StoreRepository repository;
  const GemStoreApp({super.key, required this.repository});

  @override
  Widget build(BuildContext context) {
    // Repository-ul și cubit-urile globale sunt puse deasupra aplicației,
    // ca orice ecran să le poată citi cu context.read<...>().
    return RepositoryProvider.value(
      value: repository,
      child: MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => HomeCubit(repository)..load()),
          BlocProvider(create: (_) => FavoritesCubit(repository)..load()),
        ],
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'GemStore',
          theme: ThemeData(
            useMaterial3: true,
            scaffoldBackgroundColor: Colors.white,
            colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1E1E1E)),
          ),
          home: const HomeScreen(),
        ),
      ),
    );
  }
}
