import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:property_management/cache/cache_healper.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/utils/styles.dart';
import 'package:property_management/core/widgets/report_section.dart';
import 'package:property_management/core/widgets/show_message.dart';
import 'package:property_management/core/widgets/show_message_to_login.dart';
import 'package:property_management/core/widgets/upper_waves.dart';
import 'package:property_management/core1/api/end_points.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/features/chat/presentation/views/pagechatview.dart';
import 'package:property_management/features/office/presentation/manager/office_details/office_details_cubit.dart';
import 'package:property_management/features/office/presentation/views/widgets/office_details_info_section.dart';
import 'package:property_management/features/office/presentation/views/widgets/office_details_list_view_property.dart';
import 'package:property_management/features/office/presentation/views/widgets/office_details_row_section.dart';
import 'package:property_management/features/office/presentation/views/widgets/rating_button.dart';

class OfficeDetailsPage extends StatefulWidget {
  final int id;

  const OfficeDetailsPage({super.key, required this.id});

  @override
  State<OfficeDetailsPage> createState() => _OfficeDetailsPageState();
}

class _OfficeDetailsPageState extends State<OfficeDetailsPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<OfficeDetailsCubit>().getOfficeDetails(id: widget.id);
    });
  }

  @override
  Widget build(BuildContext context) {
    final token = CacheHelper.getString(key: ApiKey.accessToken);
    final isLoggedIn = token != null && token.isNotEmpty;
    return BlocConsumer<OfficeDetailsCubit, OfficeDetailsState>(
      listener: (context, state) {
        if (state is OfficeDetailsFailure) {
          showSnackBar(context, state.errorMessage);
        }
      },
      buildWhen: (prev, curr) =>
          curr is OfficeDetailsLoading ||
          curr is OfficeDetailsFailure ||
          curr is OfficeDetailsSuccess,
      builder: (context, state) {
        if (state is OfficeDetailsLoading) {
          return Scaffold(
            backgroundColor: Colors.white,
            body: const Center(child: SpinKitFadingCircle(color: lightGreen)),
          );
        } else if (state is OfficeDetailsSuccess) {
          final office = state.officeDetails;
          return Scaffold(
            backgroundColor: Colors.white,
            appBar: PreferredSize(
              preferredSize: Size.fromHeight(
                MediaQuery.of(context).size.height * 0.1,
              ),
              child: UpperWaves(
                height: MediaQuery.of(context).size.height * 0.1,
                child: Padding(
                  padding: EdgeInsets.only(top: 18.h),
                  child: Row(
                    children: [
                      ReportSection(
                        content:
                            'Please write the reason for reporting this property here:',
                      ),
                      RatingButton(office: office),
                      IconButton(
                        onPressed: isLoggedIn
                            ? () {
                  Navigator.push(
                 context,
                MaterialPageRoute(
                builder: (context) {
                return Pagechatview(chatId: office.id,immage: office.image, officename: office.name,);
              },
            ),
          );
                
                              }
                            : () => showMessageToLogin(context),
                        icon: Icon(
                          FontAwesomeIcons.facebookMessenger,
                          shadows: [Shadow(color: darkGreen, blurRadius: 30)],
                          size: 25,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            body: RefreshIndicator(
              color: lightGreen,
              strokeWidth: 3.5,
              elevation: 10,
              backgroundColor: Colors.white,
              onRefresh: () async {
                context.read<OfficeDetailsCubit>().getOfficeDetails(
                  id: widget.id,
                  forceRefresh: true,
                );
              },
              child: Scrollbar(
                trackVisibility: true,
                thickness: 10,
                radius: Radius.circular(16),
                interactive: true,
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  child: Column(
                    children: [
                      OfficeDetailsRowSection(office: office),
                      OfficeDetailsInfoSection(office: office),
                      OfficeDetailsListViewProperty(id: widget.id),
                    ],
                  ),
                ),
              ),
            ),
          );
        } else if (state is OfficeDetailsFailure) {
          return Center(
            child: Text(
              'Failed to load details office.',
              style: Styles.styleSemiBold18.copyWith(color: red),
            ),
          );
        } else {
          return const SizedBox();
        }
      },
    );
  }
}
