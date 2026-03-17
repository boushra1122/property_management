import 'package:equatable/equatable.dart';

abstract class LocaleState extends Equatable {
  const LocaleState();

  @override
  List<Object?> get props => [];
}

class LocaleInitial extends LocaleState {
  const LocaleInitial();
}

class LocaleLoading extends LocaleState {
  const LocaleLoading();
}

class LocaleSuccess extends LocaleState {
  final String locale;
  const LocaleSuccess({required this.locale});

  @override
  List<Object?> get props => [locale];
}

class LocaleFailure extends LocaleState {
  final String errMessage;
  const LocaleFailure({required this.errMessage});

  @override
  List<Object?> get props => [errMessage];
}
