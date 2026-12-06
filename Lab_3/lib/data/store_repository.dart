import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;

import '../models/home_data.dart';
import '../models/product.dart';
import '../models/product_details.dart';

/// Singurul loc care știe de unde vin datele (aici: un fișier JSON din assets).
/// Ecranele și cubit-urile cer date doar de aici.
class StoreRepository {
  static const _path = 'assets/data/lab_v1.json';

  /// Întârziere artificială, ca să se vadă starea Loading.
  final Duration delay;

  StoreRepository({this.delay = const Duration(milliseconds: 800)});

  Map<String, dynamic>? _cache;

  /// Citește și decodează JSON-ul o singură dată (asincron).
  Future<Map<String, dynamic>> _loadJson() async {
    if (_cache != null) return _cache!;
    await Future.delayed(delay);
    final text = await rootBundle.loadString(_path);
    _cache = jsonDecode(text) as Map<String, dynamic>;
    return _cache!;
  }

  Future<HomeData> getHome() async {
    final json = await _loadJson();
    return HomeData.fromJson(json['homePage']);
  }

  /// Produsul cu detalii complete din "productPage".
  Future<ProductDetails> _getMainDetails() async {
    final json = await _loadJson();
    return ProductDetails.fromJson(json['productPage']['product']);
  }

  /// Toate produsele din JSON, fără duplicate (după id).
  Future<List<Product>> getAllProducts() async {
    final home = await getHome();
    final details = await _getMainDetails();
    final all = <String, Product>{};
    for (final p in [
      ...home.featureProducts,
      ...home.recommended,
      ...details.similarProducts,
    ]) {
      all[p.id] = p;
    }
    return all.values.toList();
  }

  Future<ProductDetails> getProductDetails(String id) async {
    final main = await _getMainDetails();
    if (main.product.id == id) return main;

    final product = (await getAllProducts()).firstWhere(
      (p) => p.id == id,
      orElse: () => throw Exception('Produsul $id nu a fost găsit'),
    );
    return ProductDetails.basic(product, similar: main.similarProducts);
  }

  /// Id-urile produselor marcate ca favorite în JSON.
  Future<Set<String>> getInitialFavorites() async {
    final json = await _loadJson();
    final product = json['productPage']['product'] as Map<String, dynamic>;
    final isFavorite = product['actions']?['isFavorite'] as bool? ?? false;
    return {if (isFavorite) product['id'] as String};
  }
}
