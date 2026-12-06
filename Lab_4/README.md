# GemStore — Lab 4: REST API, JSON Serialization, Clean Architecture

Același design ca la laboratoarele anterioare; datele vin acum de la serviciul Web:

- `GET https://test-api-jlbn.onrender.com/lab2026/v1/feed` → ecranul Home
- `GET https://test-api-jlbn.onrender.com/lab2026/v1/feed/details` → pagina de produs

State management: **flutter_bloc (Cubit)**. HTTP: pachetul **http**.

## Straturile

```
lib/
├── main.dart                  # pune use case-urile și cubit-urile globale în arbore
├── injection.dart             # construiește lanțul: ApiClient → DataSource → Repository → UseCases
│
├── core/                      # comun pentru toate straturile
│   ├── network/               # ApiClient (http), ApiConfig (URL-uri, timeout)
│   ├── error/                 # exceptions.dart (Data) și failures.dart (Domain/UI)
│   └── theme/
│
├── domain/                    # REGULILE aplicației — Dart pur, fără Flutter/HTTP/JSON
│   ├── entities/              # Product, HomeFeed, ProductDetails, Review ...
│   ├── repositories/          # StoreRepository (interfață abstractă)
│   └── usecases/              # GetHomeFeed, GetAllProducts, GetProductDetails, GetInitialFavorites
│
├── data/                      # DE UNDE vin datele
│   ├── models/                # DTO-uri cu fromJson / toJson / toEntity
│   ├── datasources/           # StoreRemoteDataSource: apelează API-ul
│   └── repositories/          # StoreRepositoryImpl: implementează interfața din Domain
│
└── presentation/              # CE vede utilizatorul
    ├── cubits/                # HomeCubit, CatalogCubit, FavoritesCubit, ProductDetailsCubit
    ├── screens/               # home, catalog, product
    ├── widgets/               # componente reutilizabile
    └── navigation.dart
```

Regula dependențelor: **Presentation → Domain ← Data**. Domain nu importă nimic din celelalte două.

## Fluxul datelor (ex. deschiderea aplicației)

```
HomeScreen ──load()──► HomeCubit ──call()──► GetHomeFeed ──► StoreRepository (interfață)
                                                                  │
                                                     StoreRepositoryImpl
                                                                  │
                                                 StoreRemoteDataSource.fetchFeed()
                                                                  │
                                                ApiClient.getJson('/feed') ──HTTP GET──► server
                                                                  │
                                                 JSON ◄──────────┘
                                                  │ jsonDecode
                                                  ▼
                                        HomeFeedModel.fromJson   (Data)
                                                  │ toEntity()
                                                  ▼
                                              HomeFeed            (Domain)
                                                  │
HomeScreen ◄──BlocBuilder── emit(HomeSuccess(feed)) ◄── HomeCubit
```

## Erori

| Unde apare                  | Excepție (Data)       | Failure (Domain)  | Ce vede utilizatorul            |
|-----------------------------|-----------------------|-------------------|---------------------------------|
| fără internet / timeout     | `NetworkException`    | `NetworkFailure`  | „Nu există conexiune…” + Reîncearcă |
| HTTP 4xx / 5xx              | `ServerException`     | `ServerFailure`   | „Serverul a răspuns cu eroare (500)” |
| JSON invalid / câmp lipsă   | `ParsingException`    | `ParsingFailure`  | „Datele primite… sunt invalide” |

Stări în UI: **Loading**, **Success**, **Empty**, **Error**.

## Teste

```
flutter test
```

- `test/data_layer_test.dart` — serializare JSON, DataSource cu `MockClient` (200, 500, JSON invalid), Repository (excepție → Failure)
- `test/widget_test.dart` — CatalogCubit cu un repository fals (căutare, sortare, Empty, Favorites, Error)
