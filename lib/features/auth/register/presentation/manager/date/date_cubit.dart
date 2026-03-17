import 'package:flutter_bloc/flutter_bloc.dart';

class DateState {
  final String? date;
  DateState({this.date});
}

class DateCubit extends Cubit<DateState> {
  DateCubit() : super(DateState());

  void selectDate(String formattedDate) {
    emit(DateState(date: formattedDate));
  }
}
