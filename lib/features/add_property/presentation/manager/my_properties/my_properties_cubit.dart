import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:property_management/core/functions/extract_cursor.dart';
import 'package:property_management/features/add_property/data/model/my_property_model.dart';
import 'package:property_management/features/add_property/data/repo/add_property_repo.dart';

part 'my_properties_state.dart';

class MyPropertiesCubit extends Cubit<MyPropertiesState> {
  final AddPropertyRepo repo;
  String? nextPageUrl;
  List<MyPropertyModel> allProperties = [];

  MyPropertiesCubit(this.repo) : super(MyPropertiesInitial());

  Future<void> getMyProperties() async {
    emit(MyPropertiesLoading());
    try {
      final response = await repo.fetchMyProperties();
      allProperties = response.properties;
      nextPageUrl = extractCursorString(response.nextPageUrl);
      emit(
        MyPropertiesSuccess(
          MyPropertyResponse(
            properties: allProperties,
            nextPageUrl: nextPageUrl,
          ),
        ),
      );
    } catch (e) {
      emit(MyPropertiesFailure(e.toString()));
    }
  }

  Future<void> getMoreMyProperties() async {
    if (nextPageUrl == null) return;
    emit(
      MyPropertiesLoadingMore(
        MyPropertyResponse(properties: allProperties, nextPageUrl: nextPageUrl),
      ),
    );
    try {
      final response = await repo.fetchMyProperties(cursor: nextPageUrl);
      allProperties.addAll(response.properties);
      nextPageUrl = extractCursorString(response.nextPageUrl);
      emit(
        MyPropertiesSuccess(
          MyPropertyResponse(
            properties: allProperties,
            nextPageUrl: nextPageUrl,
          ),
        ),
      );
    } catch (e) {
      emit(MyPropertiesFailure(e.toString()));
    }
  }

  void handleScroll(ScrollController controller) {
    if (controller.position.pixels >=
        controller.position.maxScrollExtent - 100) {
      if (state is MyPropertiesSuccess && nextPageUrl != null) {
        getMoreMyProperties();
      }
    }
  }
}
