import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/utils/styles.dart';
import 'package:property_management/core1/api/dio_consumer.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/features/add_property/data/repo/add_property_repo.dart';
import 'package:property_management/features/add_property/presentation/manager/my_properties/my_properties_cubit.dart';
import 'package:property_management/features/add_property/presentation/views/my_property_details.dart';
import 'package:property_management/features/add_property/presentation/views/widgets/custom_list_view_my_properties_item.dart';

class MyProperties extends StatefulWidget {
  const MyProperties({super.key});

  @override
  State<MyProperties> createState() => _MyPropertiesState();
}

class _MyPropertiesState extends State<MyProperties> {
  late final MyPropertiesCubit myPropertiesCubit;
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    myPropertiesCubit = MyPropertiesCubit(
      AddPropertyRepo(api: DioConsumer(dio: Dio())),
    );
    myPropertiesCubit.getMyProperties();
    _scrollController.addListener(() {
      myPropertiesCubit.handleScroll(_scrollController);
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: myPropertiesCubit,
      child: BlocBuilder<MyPropertiesCubit, MyPropertiesState>(
        builder: (context, state) {
          if (state is MyPropertiesLoading) {
            return Center(child: SpinKitFadingCircle(color: lightGreen));
          } else if (state is MyPropertiesSuccess ||
              state is MyPropertiesLoadingMore) {
            final props = state is MyPropertiesSuccess
                ? state.response.properties
                : (state as MyPropertiesLoadingMore).currentResponse.properties;
            return RefreshIndicator(
              color: lightGreen,
              strokeWidth: 3.5,
              elevation: 10,
              backgroundColor: Colors.white,
              onRefresh: () async {
                await myPropertiesCubit.getMyProperties();
              },
              child: props.isEmpty
                  ? ListView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      children: [
                        SizedBox(
                          height: MediaQuery.of(context).size.height * 0.8,
                          child: Center(
                            child: Text(
                              'No properties added yet',
                              style: Styles.styleSemiBold20.copyWith(
                                color: red,
                              ),
                            ),
                          ),
                        ),
                      ],
                    )
                  : Scrollbar(
                      thickness: 12,
                      radius: Radius.circular(16),
                      interactive: true,
                      controller: _scrollController,
                      child: ListView.builder(
                        physics: AlwaysScrollableScrollPhysics(),
                        controller: _scrollController,
                        itemCount:
                            props.length +
                            (state is MyPropertiesLoadingMore ? 1 : 0),
                        itemBuilder: (context, index) {
                          if (index == props.length) {
                            return Padding(
                              padding: EdgeInsets.all(8.h),
                              child: Center(
                                child: SpinKitFadingCircle(color: lightGreen),
                              ),
                            );
                          }
                          return InkWell(
                            onTap: () async {
                              final result = await Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => MyPropertyDetails(
                                    propertyId: props[index].id,
                                  ),
                                ),
                              );
                              if (result) {
                                myPropertiesCubit.getMyProperties();
                              }
                            },
                            child: CustomListViewMyPropertiesItem(
                              property: props[index],
                            ),
                          );
                        },
                      ),
                    ),
            );
          } else if (state is MyPropertiesFailure) {
            return Center(child: Text(state.errorMessage));
          }
          return const SizedBox();
        },
      ),
    );
  }
}
