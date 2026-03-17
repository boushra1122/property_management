// features/Authorizedoffice/presentation/manager/follow/follow_cubit.dart
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:property_management/features/Authorizedoffice/data/models/fetchfollowoffice.dart';
import 'package:property_management/features/Authorizedoffice/data/models/follow_request_model.dart';
import 'package:property_management/features/Authorizedoffice/data/repo/follow_repo.dart';

part 'follow_state.dart';

class FollowCubit extends Cubit<FollowState> {
  final FollowRepo repo;
  FollowCubit(this.repo) : super(FollowInitial());

  Future<void> postFollow(FollowRequestModel model) async {
    emit(FollowLoading());
    try {
      await repo.addFollow(model);
      emit(FollowSuccess());
    } catch (e) {
      emit(FollowFailure(e.toString()));
    }
  }

  Future<void> deleteFollow(FollowRequestModel model) async {
    emit(UnFollowLoading());
    try {
      await repo.unFollow(model);
      emit(UnFollowSuccess());
    } catch (e) {
      emit(UnFollowFailure(e.toString()));
    }
  }

  Future<void> getFollowedOffices() async {
    emit(FetchFollowListLoading());
    final response = await repo.getFollowedOffices();
    response.fold(
      (errMessage) => emit(FetchFollowListFailure(errMessage)),
      (followModel) =>
          emit(FetchFollowListSuccess(fetchFollowOfficeList: followModel)),
    );
  }
}
