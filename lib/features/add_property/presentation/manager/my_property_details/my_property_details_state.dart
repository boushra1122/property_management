part of 'my_property_details_cubit.dart';

sealed class MyPropertyDetailsState extends Equatable {
  const MyPropertyDetailsState();

  @override
  List<Object> get props => [];
}

final class MyPropertyDetailsInitial extends MyPropertyDetailsState {}

class MyPropertyDetailsLoading extends MyPropertyDetailsState {}

class MyPropertyDetailsSuccess extends MyPropertyDetailsState {
  final MyPropertyDetailsModel myPropertyDetails;
  const MyPropertyDetailsSuccess(this.myPropertyDetails);
}

class MyPropertyDetailsFailure extends MyPropertyDetailsState {
  final String message;
  const MyPropertyDetailsFailure(this.message);
}

class DeleteMyPropertyLoading extends MyPropertyDetailsState {}

class DeleteMyPropertySuccess extends MyPropertyDetailsState {}

class DeleteMyPropertyFailure extends MyPropertyDetailsState {
  final String message;
  const DeleteMyPropertyFailure(this.message);
}

class DeleteShareWithOfficeLoading extends MyPropertyDetailsState {}

class DeleteShareWithOfficeSuccess extends MyPropertyDetailsState {}

class DeleteShareWithOfficeFailure extends MyPropertyDetailsState {
  final String message;
  const DeleteShareWithOfficeFailure(this.message);
}

class DeleteImageFromMyPropertyLoading extends MyPropertyDetailsState {}

class DeleteImageFromMyPropertySuccess extends MyPropertyDetailsState {}

class DeleteImageFromMyPropertyFailure extends MyPropertyDetailsState {
  final String message;
  const DeleteImageFromMyPropertyFailure(this.message);
}

class DeleteVideoFromMyPropertyLoading extends MyPropertyDetailsState {}

class DeleteVideoFromMyPropertySuccess extends MyPropertyDetailsState {}

class DeleteVideoFromMyPropertyFailure extends MyPropertyDetailsState {
  final String message;
  const DeleteVideoFromMyPropertyFailure(this.message);
}

class UpdatePropertyLoading extends MyPropertyDetailsState {}

class UpdatePropertySuccess extends MyPropertyDetailsState {}

class UpdatePropertyFailure extends MyPropertyDetailsState {
  final String errorMessage;
  const UpdatePropertyFailure(this.errorMessage);
}
