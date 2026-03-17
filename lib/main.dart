import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:property_management/cache/cache_healper.dart';
import 'package:property_management/core1/api/dio_consumer.dart';
import 'package:property_management/features/Authorizedoffice/data/repo/follow_repo.dart';
import 'package:property_management/features/add_property/data/repo/add_property_repo.dart';
import 'package:property_management/features/auth/login/data/repo/login_repo.dart';
import 'package:property_management/features/auth/logout/data/logout_repo.dart';
import 'package:property_management/features/favourite/data/repo/favorite_repo.dart';
import 'package:property_management/features/home/data/repo/home_repo.dart';
import 'package:property_management/features/location/data/repo/location_repo.dart';
import 'package:property_management/features/notification/data/notification_service.dart';
import 'package:property_management/features/office/data/repo/office_repo.dart';
import 'package:property_management/features/property/data/repo/property_repo.dart';
import 'package:property_management/property_management.dart';

Future<void> main() async {
  final dio = Dio();
  final dioConsumer = DioConsumer(dio: dio);
  final officeRepo = OfficeRepo(api: dioConsumer);
  final logoutRepo = LogoutRepo(api: dioConsumer);
  final loginRepo = LoginRepo(api: dioConsumer);
  final locationRepo = LocationRepo(api: dioConsumer);
  final addPropertyRepo = AddPropertyRepo(api: dioConsumer);
  final propertyRepo = PropertyRepo(api: dioConsumer);
  final favoriteRepo = FavoriteRepo(api: dioConsumer);
  final followRepo = FollowRepo(api: dioConsumer);
  final homeRepo = HomeRepo(api: dioConsumer);
  

  WidgetsFlutterBinding.ensureInitialized();

  await NotificationService.initialize();

  String? token = await NotificationService.getDeviceToken();
  print("FCM Token: $token");


  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  await CacheHelper.init();

  runApp(
    PropertyManagement(
      followRepo: followRepo,
      favoriteRepo: favoriteRepo,
      propertyRepo: propertyRepo,
      officeRepo: officeRepo,
      logoutRepo: logoutRepo,
      locationRepo: locationRepo,
      addPropertyRepo: addPropertyRepo,
      dioConsumer: dioConsumer,
      loginRepo: loginRepo,
      homeRepo: homeRepo,
    ),
  );
}
