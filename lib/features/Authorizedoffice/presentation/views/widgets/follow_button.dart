import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/utils/styles.dart';
import 'package:property_management/core/widgets/show_message.dart';
import 'package:property_management/core/widgets/show_message_to_login.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/features/Authorizedoffice/data/models/follow_request_model.dart';
import 'package:property_management/features/Authorizedoffice/presentation/manager/follow/follow_cubit.dart';

class FollowButton extends StatefulWidget {
  const FollowButton({super.key, required this.isFollowed, required this.id});
  final String isFollowed;
  final int id;
  @override
  State<FollowButton> createState() => _FollowButtonState();
}

class _FollowButtonState extends State<FollowButton> {
  late String _isFollowed;

  @override
  void initState() {
    super.initState();
    _isFollowed = widget.isFollowed;
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<FollowCubit, FollowState>(
      listener: (context, state) {
        if (state is FollowSuccess) {
          setState(() => _isFollowed = 'true');
        } else if (state is UnFollowSuccess) {
          setState(() => _isFollowed = 'false');
        } else if (state is FollowFailure || state is UnFollowFailure) {
          showSnackBar(context, 'Failed to do the work !');
        }
      },
      child: TextButton(
        style: TextButton.styleFrom(
          backgroundColor: _isFollowed == 'true' ? lightGreen : Colors.white,
          padding: EdgeInsets.symmetric(horizontal: 8.h, vertical: 0.h),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(color: darkGreen2),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              _isFollowed == 'true'
                  ? FontAwesomeIcons.check
                  : FontAwesomeIcons.plus,
              size: 12.h,
              color: _isFollowed == 'true' ? Colors.white : lightGreen,
            ),
            Text(
              _isFollowed == 'true' ? 'Following' : 'Follow',
              style: Styles.styleBold10.copyWith(
                color: _isFollowed == 'true' ? Colors.white : lightGreen,
              ),
            ),
          ],
        ),
        onPressed: () {
          final model = FollowRequestModel(officeId: widget.id);
          if (_isFollowed == 'null') {
            showMessageToLogin(context);
          } else if (_isFollowed == 'true') {
            context.read<FollowCubit>().deleteFollow(model);
          } else {
            context.read<FollowCubit>().postFollow(model);
          }
        },
      ),
    );
  }
}
