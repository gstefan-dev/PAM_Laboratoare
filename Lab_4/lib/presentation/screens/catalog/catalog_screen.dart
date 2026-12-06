import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../cubits/catalog/catalog_cubit.dart';
import '../../cubits/catalog/catalog_state.dart';
import '../../cubits/favorites/favorites_cubit.dart';
import '../../../domain/usecases/get_all_products.dart';
import '../../../core/theme/app_colors.dart';
import '../../widgets/state_views.dart';
import 'widgets/filter_bar.dart';
import 'widgets/product_grid.dart';
import 'widgets/search_field.dart';

/// Lista tuturor produselor: căutare, filtrare, sortare, favorite.
class CatalogScreen extends StatelessWidget {
  const CatalogScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Cubit-ul trăiește doar cât e deschis ecranul
    return BlocProvider(
      create: (context) => CatalogCubit(
        context.read<GetAllProducts>(),
        context.read<FavoritesCubit>(),
      )..load(),
      child: const _CatalogView(),
    );
  }
}

class _CatalogView extends StatelessWidget {
  const _CatalogView();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CatalogCubit>();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        foregroundColor: AppColors.dark,
        centerTitle: true,
        title: const Text('All Products',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
      ),
      body: Column(
        children: [
          SearchField(onChanged: cubit.search),
          BlocBuilder<CatalogCubit, CatalogState>(
            buildWhen: (a, b) =>
                a.query.filter != b.query.filter || a.query.sort != b.query.sort,
            builder: (context, state) => FilterBar(
              filter: state.query.filter,
              sort: state.query.sort,
              onFilter: cubit.setFilter,
              onSort: cubit.setSort,
            ),
          ),
          Expanded(
            child: BlocBuilder<CatalogCubit, CatalogState>(
              builder: (context, state) => switch (state) {
                CatalogLoading() => const LoadingView(),
                CatalogError(:final message) =>
                  ErrorView(message: message, onRetry: cubit.load),
                CatalogEmpty(:final query) => EmptyView(
                    message: query.filter == CatalogFilter.favorites
                        ? 'Nu ai produse favorite încă'
                        : 'Niciun produs pentru „${query.search}”',
                    icon: query.filter == CatalogFilter.favorites
                        ? Icons.favorite_border_rounded
                        : Icons.search_off_rounded,
                  ),
                CatalogSuccess(:final products) => ProductGrid(products: products),
              },
            ),
          ),
        ],
      ),
    );
  }
}
