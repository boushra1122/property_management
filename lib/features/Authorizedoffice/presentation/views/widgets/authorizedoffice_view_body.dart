// features/Authorizedoffice/presentation/views/widgets/authorizedoffice_view_body.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/utils/styles.dart';
import 'package:property_management/core/widgets/show_message.dart';
import 'package:property_management/features/Authorizedoffice/data/models/fetchfollowoffice.dart';
import 'package:property_management/features/Authorizedoffice/presentation/manager/follow/follow_cubit.dart';
import 'package:property_management/features/Authorizedoffice/presentation/views/widgets/authorizedofficeappar_view_body.dart';
import 'package:property_management/features/Authorizedoffice/presentation/views/widgets/authorizedofficebody_view_body.dart';

class AuthorizedofficeViewBody extends StatefulWidget {
  const AuthorizedofficeViewBody({super.key});

  @override
  State<AuthorizedofficeViewBody> createState() =>
      _AuthorizedofficeViewBodyState();
}

class _AuthorizedofficeViewBodyState extends State<AuthorizedofficeViewBody> {
  List<Offices> _offices = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    context.read<FollowCubit>().getFollowedOffices();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: BlocListener<FollowCubit, FollowState>(
        listener: (context, state) {
          if (state is FetchFollowListSuccess) {
            setState(() {
              _offices = state.fetchFollowOfficeList.data?.offices ?? [];
              _isLoading = false;
            });
          } else if (state is FetchFollowListFailure) {
            setState(() {
              _isLoading = false;
            });
            showSnackBar(context, state.errorMessage);
            }
        },
        child: _isLoading
            ? const Center(child: SpinKitFadingCircle(color: lightGreen))
            : _offices.isEmpty
            ?  Center(
                child: Text(
                  "No followed offices available",
                  style:Styles.styleSemiBold18.copyWith(color: red) 
                ),
              )
            : CustomScrollView(
                slivers: [
                  AuthorizedofficeapparViewBody(),
                  AuthorizedofficebodyViewBody(offices: _offices),
                ],
              ),
      ),
    );
  }
}
