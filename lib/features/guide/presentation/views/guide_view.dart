// features/guide/presentation/views/guide_view.dart
import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:property_management/core1/api/dio_consumer.dart';
import 'package:property_management/features/guide/presentation/manager/cubit/states_cubit.dart';
import 'package:property_management/features/guide/presentation/views/widgets/guide_view_body.dart';

class GuideView extends StatelessWidget {
  const GuideView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => StatesCubit(DioConsumer(dio: Dio())),
      child: const GuideViewBody(),
    );
  }
}
