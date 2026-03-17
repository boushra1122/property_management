import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/utils/styles.dart';
import 'package:property_management/core/widgets/header_section.dart';
import 'package:property_management/features/office/presentation/views/widgets/search_section.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/features/office/presentation/manager/office/office_cubit.dart';
import 'package:property_management/features/office/presentation/views/widgets/office_filter_bottom_sheet.dart';
import 'package:property_management/features/office/presentation/views/widgets/office_list_view.dart';

class OfficePage extends StatefulWidget {
  const OfficePage({super.key});

  @override
  State<OfficePage> createState() => _OfficePageState();
}

class _OfficePageState extends State<OfficePage>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  final ScrollController scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final cubit = context.read<OfficeCubit>();
      cubit.getOffices();
    });
    scrollController.addListener(() {
      context.read<OfficeCubit>().handleScroll(scrollController);
    });
  }

  @override
  void dispose() {
    scrollController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final cubit = context.read<OfficeCubit>();
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(50.h),
        child: HeaderSection(
          title: 'Offices',
          height: 55.h,
          topPadding: 5.h,
          titleSize: 22.h,
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SearchSection(
            controller: _searchController,
            horizontal: 20.h,
            vertical: 20.h,
            onPressed: () {
              showModalBottomSheet(
                backgroundColor: Colors.white,
                context: context,
                isScrollControlled: true,
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(50)),
                ),
                builder: (context) => OfficeFilterBottomSheet(
                  onApply: (filter) {
                    cubit.getOfficesByFilter(filter);
                    _searchController.clear();
                  },
                ),
              );
            },
            onSearch: (query) {
              if (query.isEmpty) {
                cubit.getOffices();
              } else {
                cubit.getOfficesBySearch(query: query);
              }
            },
          ),
          Expanded(
            child: BlocBuilder<OfficeCubit, OfficeState>(
              builder: (context, state) {
                if (state is OfficeLoading || state is OfficeInitial) {
                  return const Center(
                    child: SpinKitFadingCircle(color: lightGreen),
                  );
                } else if (state is OfficeSuccess ||
                    state is OfficeLoadingMore) {
                  final data = state is OfficeSuccess
                      ? state.office
                      : (state as OfficeLoadingMore).currentOffices;
                  return RefreshIndicator(
                    color: lightGreen,
                    strokeWidth: 3.5,
                    elevation: 10,
                    backgroundColor: Colors.white,
                    onRefresh: () async {
                      cubit.getOffices(forceRefresh: true);
                      _searchController.clear();
                    },
                    child: data.isEmpty
                        ? ListView(
                            physics: const AlwaysScrollableScrollPhysics(),
                            children: [
                              SizedBox(
                                height:
                                    MediaQuery.of(context).size.height * 0.5,
                                child: Center(
                                  child: Text(
                                    'No offices found.',
                                    style: Styles.styleSemiBold16.copyWith(
                                      color: red,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          )
                        : OfficeListView(
                            controller: scrollController,
                            offices: data,
                          ),
                  );
                } else if (state is OfficeFailure) {
                  return Center(
                    child: Text(
                      'Failed to load offices.',
                      style: Styles.styleSemiBold18.copyWith(color: red),
                    ),
                  );
                } else {
                  return const SizedBox();
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
