// features/favourite/presentation/manager/favorite/favorite_cubit.dart
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:property_management/features/favourite/data/models/favorite_request_model.dart';
import 'package:property_management/features/favourite/data/models/fetchfavouriteproperty.dart';
import 'package:property_management/features/favourite/data/repo/favorite_repo.dart';

part 'favorite_state.dart';

class FavoriteCubit extends Cubit<FavoriteState> {
  final FavoriteRepo repo;
  FavoriteCubit(this.repo) : super(FavoriteInitial());

  Future<void> postFavorite(FavoriteRequestModel model) async {
    emit(AddFavoriteLoading());
    try {
      await repo.addFavorite(model);
      emit(AddFavoriteSuccess());
    } catch (e) {
      emit(AddFavoriteFailure(e.toString()));
    }
  }

  Future<void> deleteFavorite(FavoriteRequestModel model) async {
    emit(DeleteFavoriteLoading());
    try {
      await repo.cancelAddToFavorite(model);
      emit(DeleteFavoriteSuccess());
    } catch (e) {
      emit(DeleteFavoriteFailure(e.toString()));
    }
  }

  Future<void> getFavouriteProperty() async {
    emit(FetchFavoriteLoading());
    final response = await repo.getFavoriteProperties();
    response.fold(
      (errMessage) => emit(FetchFavoriteFailure(errMessage)),
      (favoriteModel) =>
          emit(FetchFavoriteSuccess(fetchFavouriteProperty: favoriteModel)),
    );
  }
}
