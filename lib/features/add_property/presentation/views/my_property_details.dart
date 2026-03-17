import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:intl/intl.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/utils/styles.dart';
import 'package:property_management/core1/api/dio_consumer.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/features/add_property/data/repo/add_property_repo.dart';
import 'package:property_management/features/add_property/presentation/manager/my_property_details/my_property_details_cubit.dart';
import 'package:property_management/features/add_property/presentation/views/widgets/edit_my_property_details.dart';
import 'package:property_management/features/add_property/presentation/views/widgets/my_property_details_header_section.dart';
import 'package:property_management/features/add_property/presentation/views/widgets/my_property_common_fields.dart';
import 'package:property_management/features/add_property/presentation/views/widgets/my_property_dynamic_fields.dart';
import 'package:property_management/features/add_property/presentation/views/widgets/my_property_offices_list.dart';

class MyPropertyDetails extends StatefulWidget {
  const MyPropertyDetails({super.key, required this.propertyId});
  final int propertyId;

  @override
  State<MyPropertyDetails> createState() => _MyPropertyDetailsState();
}

class _MyPropertyDetailsState extends State<MyPropertyDetails> {
  late final MyPropertyDetailsCubit _detailsCubit;

  @override
  void initState() {
    super.initState();
    _detailsCubit = MyPropertyDetailsCubit(
      AddPropertyRepo(api: DioConsumer(dio:  Dio())),
    );
    _detailsCubit.getMyPropertyDetails(widget.propertyId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(60.h),
        child: MyPropertyDetailsHeaderSection(
          onPressed: () async {
            final result = await Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => BlocProvider.value(
                  value: _detailsCubit,
                  child: EditMyPropertyDetails(id: widget.propertyId),
                ),
              ),
            );
            if (result == true) {
              _detailsCubit.getMyPropertyDetails(widget.propertyId);
            }
          },
        ),
      ),
      body: BlocProvider.value(
        value: _detailsCubit,
        child: BlocBuilder<MyPropertyDetailsCubit, MyPropertyDetailsState>(
          builder: (context, state) {
            if (state is MyPropertyDetailsLoading) {
              return Center(child: SpinKitFadingCircle(color: lightGreen));
            } else if (state is MyPropertyDetailsFailure) {
              return Center(child: Text(state.message));
            } else if (state is MyPropertyDetailsSuccess) {
              final property = state.myPropertyDetails;
              return SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.h),
                      child: ListTile(
                        contentPadding: EdgeInsets.zero,
                        title: Text("Created At", style: Styles.styleBold16),
                        subtitle: Text(
                          DateFormat(
                            'yyyy-MM-dd   HH:mm',
                          ).format(DateTime.parse(property.createdAt)),
                          style: Styles.styleRegular16.copyWith(
                            color: lightGreen,
                          ),
                        ),
                      ),
                    ),
                    MyPropertyCommonFields(property: property),
                    MyPropertyDynamicFields(
                      attributes: property.propertyAttributes,
                    ),
                    MyPropertyOfficesList(
                      state: false,
                      offices: property.propertyOffices,
                    ),
                  ],
                ),
              );
            }
            return const SizedBox();
          },
        ),
      ),
    );
  }
}
