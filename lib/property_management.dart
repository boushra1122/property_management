import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:property_management/core1/api/dio_consumer.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/features/Authorizedoffice/data/repo/follow_repo.dart';
import 'package:property_management/features/Authorizedoffice/presentation/manager/follow/follow_cubit.dart';
import 'package:property_management/features/add_property/data/repo/add_property_repo.dart';
import 'package:property_management/features/add_property/presentation/manager/add_property/add_property_cubit.dart';
import 'package:property_management/features/add_property/presentation/manager/property_attributes/property_attributes_cubit.dart';
import 'package:property_management/features/add_property/presentation/manager/property_type/property_type_cubit.dart';
import 'package:property_management/features/auth/Editprofile&setting/presentation/manager/cubit/profile_cubit.dart';
import 'package:property_management/features/auth/changeemail/presentation/manager/cubit/changeemail_cubit.dart';
import 'package:property_management/features/auth/changepassword/presentation/manager/cubit/changepassword_cubit.dart';
import 'package:property_management/features/auth/changepassword/presentation/manager/cubit/forgetpassword_cubit.dart';
import 'package:property_management/features/auth/login/data/repo/login_repo.dart';
import 'package:property_management/features/auth/login/presentation/manager/login/login_cubit.dart';
import 'package:property_management/features/auth/logout/data/logout_repo.dart';
import 'package:property_management/features/auth/logout/presentation/manager/logout_cubit.dart';
import 'package:property_management/features/auth/otp/presentation/manager/otp/cubit/otp_cubit.dart';
import 'package:property_management/features/chat/presentation/manager/cubit/chat_cubit.dart';
import 'package:property_management/features/favourite/data/repo/favorite_repo.dart';
import 'package:property_management/features/favourite/presentation/manager/favorite/favorite_cubit.dart';
import 'package:property_management/features/guide/presentation/manager/cubit/guide_cubit.dart';
import 'package:property_management/features/home/data/repo/home_repo.dart';
import 'package:property_management/features/home/presentation/manager/home/home_cubit.dart';
import 'package:property_management/features/language/manager/locale_cubit.dart';
import 'package:property_management/features/language/presentation/views/translation.dart';
import 'package:property_management/features/location/data/repo/location_repo.dart';
import 'package:property_management/features/location/presentation/manager/city/city_cubit.dart';
import 'package:property_management/features/location/presentation/manager/state/state_cubit.dart';
import 'package:property_management/features/office/data/repo/office_repo.dart';
import 'package:property_management/features/office/presentation/manager/office/office_cubit.dart';
import 'package:property_management/features/office/presentation/manager/office_details/office_details_cubit.dart';
import 'package:property_management/features/property/data/repo/property_repo.dart';
import 'package:property_management/features/property/presentation/manager/property/property_cubit.dart';
import 'package:property_management/features/property/presentation/manager/property_details/property_details_cubit.dart';
import 'package:property_management/features/splash/presentation/views/onboard_page.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

class PropertyManagement extends StatelessWidget {
  final OfficeRepo officeRepo;
  final LogoutRepo logoutRepo;
  final LoginRepo loginRepo;
  final FavoriteRepo favoriteRepo;
  final LocationRepo locationRepo;
  final DioConsumer dioConsumer;
  final AddPropertyRepo addPropertyRepo;
  final FollowRepo followRepo;
  final PropertyRepo propertyRepo;
  final HomeRepo homeRepo;
  const PropertyManagement({
    super.key,
    required this.officeRepo,
    required this.logoutRepo,
    required this.locationRepo,
    required this.addPropertyRepo,
    required this.dioConsumer,
    required this.propertyRepo,
    required this.loginRepo,
    required this.favoriteRepo,
    required this.followRepo,
    required this.homeRepo,
  });

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<OtpCubit>(create: (_) => OtpCubit(dioConsumer)),
        BlocProvider<ForgetpasswordCubit>(
          create: (_) => ForgetpasswordCubit(dioConsumer),
        ),
        BlocProvider<ChangeemailCubit>(
          create: (_) => ChangeemailCubit(dioConsumer),
        ),
        BlocProvider<ChangepasswordCubit>(
          create: (_) => ChangepasswordCubit(dioConsumer),
        ),
        BlocProvider<StateCubit>(create: (_) => StateCubit(locationRepo)),
        BlocProvider<CityCubit>(create: (_) => CityCubit(locationRepo)),
        BlocProvider<LoginCubit>(create: (_) => LoginCubit(loginRepo)),
        BlocProvider<OfficeCubit>(create: (_) => OfficeCubit(officeRepo)),
        BlocProvider<OfficeDetailsCubit>(
          create: (_) => OfficeDetailsCubit(officeRepo),
        ),
        BlocProvider<LogoutCubit>(create: (_) => LogoutCubit(logoutRepo)),
        BlocProvider<PropertyTypeCubit>(
          create: (_) => PropertyTypeCubit(addPropertyRepo),
        ),
        BlocProvider<PropertyAttributesCubit>(
          create: (_) => PropertyAttributesCubit(addPropertyRepo),
        ),
        BlocProvider<AddPropertyCubit>(
          create: (_) => AddPropertyCubit(addPropertyRepo),
        ),
        BlocProvider<PropertyCubit>(create: (_) => PropertyCubit(propertyRepo)),
        BlocProvider<PropertyDetailsCubit>(
          create: (_) => PropertyDetailsCubit(propertyRepo),
        ),
        BlocProvider<FavoriteCubit>(create: (_) => FavoriteCubit(favoriteRepo)),
        BlocProvider<FollowCubit>(create: (_) => FollowCubit(followRepo)),
        BlocProvider<HomeCubit>(create: (_) => HomeCubit(homeRepo)),
        BlocProvider<GuideCubit>(create: (_) => GuideCubit(dioConsumer)),
        BlocProvider<ProfileCubit>(create: (_) => ProfileCubit(dioConsumer)),
        BlocProvider<ChatCubit>(create: (_) => ChatCubit(dioConsumer)),
         BlocProvider<LocaleCubit>(create: (_) => LocaleCubit(dioConsumer)),
      ],
      child: Sizer(
        builder: (context, orientation, deviceType) => GetMaterialApp(
                translations: MyTranslation(),
           locale: const Locale('en', 'US'),        
           fallbackLocale: const Locale('en', 'US'),
          navigatorKey: navigatorKey,
          debugShowCheckedModeBanner: false,
          home: OnboardPage(),
        ),
      ),
    );
  }
}

