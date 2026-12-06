import '../../../domain/entities/home_feed.dart';

/// Stările posibile ale ecranului Home.
sealed class HomeState {
  const HomeState();
}

class HomeLoading extends HomeState {
  const HomeLoading();
}

class HomeSuccess extends HomeState {
  final HomeFeed data;
  final String selectedCategoryId;

  const HomeSuccess(this.data, {required this.selectedCategoryId});

  HomeSuccess copyWith({String? selectedCategoryId}) => HomeSuccess(
        data,
        selectedCategoryId: selectedCategoryId ?? this.selectedCategoryId,
      );
}

class HomeEmpty extends HomeState {
  const HomeEmpty();
}

class HomeError extends HomeState {
  final String message;
  const HomeError(this.message);
}
