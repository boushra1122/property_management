import 'dart:ui';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:property_management/core1/api/api_consumer.dart';
import 'package:property_management/core1/api/end_points.dart';
import 'package:property_management/cache/cache_healper.dart';
import 'locale_state.dart';

class LocaleCubit extends Cubit<LocaleState> {
  final ApiConsumer api;

  LocaleCubit(this.api) : super(const LocaleInitial());

  Future<void> changeLocale(String locale) async {
    emit(const LocaleLoading());

    final url = EndPoints.locale.replaceFirst('{locale}', locale);

    try {
     
      final csrfResponse = await api.getRaw('/api/csrf-cookie');

      final setCookie = csrfResponse.headers['set-cookie']?.join(',') ?? '';
      final rawToken = RegExp(r'XSRF-TOKEN=([^;]+);').firstMatch(setCookie)?.group(1) ?? '';
      final xsrfToken = Uri.decodeComponent(rawToken);

      if (xsrfToken.isEmpty) {
        emit(const LocaleFailure(errMessage: "فشل الحصول على CSRF Token"));
        return;
      }

      final cookies = setCookie.split(',').map((e) => e.split(';').first).join('; ');

      final response = await api.post(
        url,
        headers: {
          'X-XSRF-TOKEN': xsrfToken,
          'Cookie': cookies,
        },
        requiresToken: true,
      );

      if (response['success'] == true) {
        
        await CacheHelper.saveData(key: ApiKey.locale, value: locale);

      
        Get.updateLocale(Locale(locale == 'ar' ? 'ar' : 'en', locale == 'ar' ? 'EG' : 'US'));

        emit(LocaleSuccess(locale: locale));
      } else {
        final errMsg = response['message'] ?? response['error_message'] ?? "حدث خطأ غير معروف";
        emit(LocaleFailure(errMessage: errMsg));
      }
    } catch (e) {
      emit(LocaleFailure(errMessage: e.toString()));
    }
  }
}
