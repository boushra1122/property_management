// features/auth/Editprofile&setting/presentation/views/widgets/profilebodyimage_view_body.dart
// ignore_for_file: public_member_api_docs, sort_constructors_first
// features/auth/Editprofile&setting/presentation/views/widgets/profilebodyimage_view_body.dart
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:property_management/constants.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/features/auth/Editprofile&setting/data/model/profilemodel.dart';
import 'package:property_management/features/auth/Editprofile&setting/presentation/views/editprofile_view.dart';

class ProfilebodyimageViewBody extends StatelessWidget {
  final User profileuser;
  const ProfilebodyimageViewBody({super.key, required this.profileuser});

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        CircleAvatar(
          radius: 80,
          backgroundColor: Colors.grey.shade200,
          backgroundImage:
              (profileuser.image != null && profileuser.image!.isNotEmpty)
              ? NetworkImage(profileuser.image!)
              : null,
          child: (profileuser.image == null || profileuser.image!.isEmpty)
              ? Icon(Icons.person, size: 60, color: Colors.grey.shade600)
              : null,
        ),
        Positioned(
          bottom: 0,
          right: 0,
          child: InkWell(
            borderRadius: BorderRadius.circular(30),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => EditprofileView(profileuser: profileuser),
                ),
              );
            },
            child: Container(
              padding:  EdgeInsets.all(10),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: lightGreen,
              ),
              child: Icon(FontAwesomeIcons.pencil, size: 20, color: appTheme.whiteCustom),
            ),
          ),
        ),
      ],
    );
  }
}
