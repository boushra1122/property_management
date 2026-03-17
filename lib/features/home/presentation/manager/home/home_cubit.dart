import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:property_management/core/functions/extract_cursor.dart';
import 'package:property_management/features/home/data/models/properties_reels_model.dart';
import 'package:property_management/features/home/data/repo/home_repo.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit(this.repo) : super(HomeInitial());

  final HomeRepo repo;

  String? nextCursor;
  List<PropertiesReelsModel> _allproperties = [];
  final scrollController = ScrollController();
  List<PropertiesReelsModel>? _cachedInitial;

  void getPropertiesReels({bool forceRefresh = false}) async {
    if (!forceRefresh && _cachedInitial != null) {
      emit(PropertyReelsSuccess(_cachedInitial!));
      return;
    }
    emit(PropertyReelsLoading());
    try {
      final property = await repo.fetchPropertiesReels();
      _allproperties = property.properties;
      _cachedInitial = _allproperties;
      nextCursor = extractCursorString(property.nextPageUrl);
      emit(PropertyReelsSuccess(_allproperties));
    } catch (e) {
      emit(PropertyReelsFailure(e.toString()));
    }
  }

  void getMorePropertiesReels() async {
    if (nextCursor == null) return;
    emit(PropertyReelsLoadingMore(List.of(_allproperties)));
    try {
      final response = await repo.fetchPropertiesReels(cursor: nextCursor);
      _allproperties.addAll(response.properties);
      nextCursor = extractCursorString(response.nextPageUrl);
      emit(PropertyReelsSuccess(_allproperties));
    } catch (e) {
      emit(PropertyReelsFailure(e.toString()));
    }
  }

  void handleScroll(ScrollController controller) {
    if (controller.position.pixels >=
        controller.position.maxScrollExtent - 100) {
      if (state is PropertyReelsSuccess && nextCursor != null) {
        getMorePropertiesReels();
      }
    }
  }
}
