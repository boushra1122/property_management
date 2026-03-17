import 'package:dio/dio.dart';
import 'package:property_management/cache/cache_healper.dart';
import 'package:property_management/core1/api/end_points.dart';

class ApiInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final requiresLocale = options.extra['requiresLocale'] ?? true;

    if (requiresLocale) {
      // جلب اللغة من الكاش
      String? savedLocale = CacheHelper.getData(key: ApiKey.locale);

      // إذا أول مرة → اجعلها "en" واحفظها
      if (savedLocale == null || savedLocale.isEmpty) {
        savedLocale = 'en';
        CacheHelper.saveData(key: ApiKey.locale, value: savedLocale);
      }

      // أضف اللغة لهيدر الطلب
      options.headers[ApiKey.locale] = savedLocale;
    }

    final requiresToken = options.extra['requiresToken'] ?? true;

    if (requiresToken) {
      final token = CacheHelper.getData(key: ApiKey.accessToken);
      if (token != null) {
        options.headers[ApiKey.authorization] = 'Bearer $token';
      }
    }

    super.onRequest(options, handler);
  }
}
