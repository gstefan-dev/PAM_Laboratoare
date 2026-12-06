# GemStore — Lab: State Management + programare asincronă

State management: **flutter_bloc (Cubit)**. Datele: `assets/data/lab_v1.json`, încărcate asincron.

## Structura

```
lib/
├── main.dart                 # RepositoryProvider + BlocProvider-e globale
├── navigation.dart           # toate Navigator.push într-un loc
├── data/
│   └── store_repository.dart # citește JSON-ul asincron (rootBundle + jsonDecode)
├── models/                   # Product, HomeData, ProductDetails, Review ... + fromJson
├── cubits/
│   ├── home/                 # HomeCubit: Loading / Success / Empty / Error
│   ├── catalog/              # CatalogCubit: căutare, filtrare, sortare
│   ├── favorites/            # FavoritesCubit: set de id-uri favorite (global)
│   └── product/              # ProductDetailsCubit: detalii, culoare, mărime
├── screens/
│   ├── home/                 # ecranul principal + componentele lui
│   ├── catalog/              # lista tuturor produselor (search, filtre, sort)
│   └── product/              # pagina de detalii
├── widgets/                  # componente reutilizabile (ProductCard, AppImage, ...)
└── theme/app_colors.dart
```

## Fluxul datelor

JSON → `StoreRepository` (async) → Cubit → `emit(stare)` → `BlocBuilder` redesenează UI-ul.

## Stări

| Stare   | Când apare                                   |
|---------|----------------------------------------------|
| Loading | cât se citește JSON-ul (~0.8 s)              |
| Success | datele s-au încărcat                         |
| Empty   | căutarea/filtrul nu găsește nimic; produs fără recenzii |
| Error   | JSON-ul lipsește sau e invalid → buton „Reîncearcă” |

## Funcționalități

- Căutare după nume, filtre (All / Favorites / Under $40 / $40+), sortare (preț, nume) — ecranul Catalog (iconița 🔍 sau „Show all”).
- Favorite: inimioara de pe carduri și din pagina de detalii (sincronizate prin `FavoritesCubit`).
- Navigare la detalii de pe orice produs.

## Teste

`flutter test` — testează căutarea, sortarea, starea Empty și filtrul Favorites din `CatalogCubit`.
