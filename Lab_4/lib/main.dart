import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'injection.dart';
import 'presentation/cubits/favorites/favorites_cubit.dart';
import 'presentation/cubits/home/home_cubit.dart';
import 'presentation/screens/home/home_screen.dart';

void main() => runApp(GemStoreApp(dependencies: AppDependencies.create()));

class GemStoreApp extends StatelessWidget {
  final AppDependencies dependencies;
  const GemStoreApp({super.key, required this.dependencies});

  @override
  Widget build(BuildContext context) {
    // Use case-urile și cubit-urile globale sunt puse deasupra aplicației,
    // ca orice ecran să le poată citi cu context.read<...>().
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider.value(value: dependencies.getHomeFeed),
        RepositoryProvider.value(value: dependencies.getAllProducts),
        RepositoryProvider.value(value: dependencies.getProductDetails),
        RepositoryProvider.value(value: dependencies.getInitialFavorites),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => HomeCubit(dependencies.getHomeFeed)..load()),
          BlocProvider(
            create: (_) => FavoritesCubit(dependencies.getInitialFavorites)..load(),
          ),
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
