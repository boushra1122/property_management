// features/Authorizedoffice/presentation/manager/follow/follow_state.dart
part of 'follow_cubit.dart';

sealed class FollowState extends Equatable {
  const FollowState();

  @override
  List<Object> get props => [];
}

final class FollowInitial extends FollowState {}

final class FollowLoading extends FollowState {}

final class FollowSuccess extends FollowState {}

final class FollowFailure extends FollowState {
  final String errorMessage;
  const FollowFailure(this.errorMessage);
}

final class UnFollowLoading extends FollowState {}

final class UnFollowSuccess extends FollowState {}

final class UnFollowFailure extends FollowState {
  final String errorMessage;
  const UnFollowFailure(this.errorMessage);
}

final class FetchFollowListLoading extends FollowState {}

final class FetchFollowListSuccess extends FollowState {
final  FetchFollowOffice fetchFollowOfficeList;

  const FetchFollowListSuccess({required this.fetchFollowOfficeList});

  
}

final class FetchFollowListFailure extends FollowState {
  final String errorMessage;
  const FetchFollowListFailure(this.errorMessage);
}
