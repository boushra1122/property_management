// features/favourite/presentation/manager/favorite/favorite_state.dart
part of 'favorite_cubit.dart';

sealed class FavoriteState extends Equatable {
  const FavoriteState();

  @override
  List<Object> get props => [];
}

final class FavoriteInitial extends FavoriteState {}

final class AddFavoriteLoading extends FavoriteState {}

final class AddFavoriteSuccess extends FavoriteState {}

final class AddFavoriteFailure extends FavoriteState {
  final String errorMessage;
  const AddFavoriteFailure(this.errorMessage);
}

final class DeleteFavoriteLoading extends FavoriteState {}

final class DeleteFavoriteSuccess extends FavoriteState {}

final class DeleteFavoriteFailure extends FavoriteState {
  final String errorMessage;
  const DeleteFavoriteFailure(this.errorMessage);
}

final class FetchFavoriteLoading extends FavoriteState {}

final class FetchFavoriteSuccess extends FavoriteState {
  final FetchFavouriteProperty fetchFavouriteProperty;

  const FetchFavoriteSuccess({required this.fetchFavouriteProperty});
}

final class FetchFavoriteFailure extends FavoriteState {
  final String errorMessage;
  const FetchFavoriteFailure(this.errorMessage);
}
