import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../cubits/home/home_cubit.dart';
import '../../cubits/home/home_state.dart';
import '../../../domain/entities/home_feed.dart';
import '../../navigation.dart';
import '../../widgets/product_list.dart';
import '../../widgets/section_header.dart';
import '../../widgets/state_views.dart';
import 'widgets/category_list.dart';
import 'widgets/hero_banner.dart';
import 'widgets/new_collection_banner.dart';
import 'widgets/recommended_card.dart';
import 'widgets/top_bar.dart';
import 'widgets/top_collection.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        // BlocBuilder redesenează ecranul la fiecare stare nouă din HomeCubit
        child: BlocBuilder<HomeCubit, HomeState>(
          builder: (context, state) => switch (state) {
            HomeLoading() => const LoadingView(
                message: 'Se încarcă datele de la server...\n'
                    'Prima pornire poate dura până la un minut.',
              ),
            HomeEmpty() => const EmptyView(
                message: 'Magazinul nu are produse momentan',
                icon: Icons.inventory_2_outlined,
              ),
            HomeError(:final message) => ErrorView(
                message: message,
                onRetry: () => context.read<HomeCubit>().load(),
              ),
            HomeSuccess s => _HomeContent(s),
          },
        ),
      ),
    );
  }
}

class _HomeContent extends StatelessWidget {
  final HomeSuccess state;
  const _HomeContent(this.state);

  @override
  Widget build(BuildContext context) {
    final HomeFeed data = state.data;

    return RefreshIndicator(
      onRefresh: () => context.read<HomeCubit>().load(forceRefresh: true),
      child: ListView(
        padding: const EdgeInsets.only(bottom: 24),
        children: [
          TopBar(
            title: data.storeName,
            onSearch: () => AppNavigator.openCatalog(context),
          ),
          const SizedBox(height: 20),
          CategoryList(
            categories: data.categories,
            selectedId: state.selectedCategoryId,
            onSelect: (id) => context.read<HomeCubit>().selectCategory(id),
          ),
          const SizedBox(height: 20),
          HeroBanner(data: data.heroBanner),
          const SizedBox(height: 26),
          SectionHeader(
            'Feature Products',
            onShowAll: () => AppNavigator.openCatalog(context),
          ),
          HorizontalProductList(
            products: data.featureProducts,
            onTap: (p) => AppNavigator.openProduct(context, p.id),
          ),
          const SizedBox(height: 20),
          NewCollectionBanner(data: data.newCollection),
          const SizedBox(height: 26),
          SectionHeader(
            'Recommended',
            onShowAll: () => AppNavigator.openCatalog(context),
          ),
          SizedBox(
            height: 66,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: data.recommended.length,
              separatorBuilder: (_, _) => const SizedBox(width: 14),
              itemBuilder: (_, i) => RecommendedCard(
                product: data.recommended[i],
                onTap: () => AppNavigator.openProduct(context, data.recommended[i].id),
              ),
            ),
          ),
          const SizedBox(height: 26),
          const SectionHeader('Top Collection'),
          TopCollection(collections: data.topCollections, promos: data.categoryPromos),
        ],
      ),
    );
  }
}
