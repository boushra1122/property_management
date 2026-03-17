// import 'package:flutter/material.dart';
// import 'package:font_awesome_flutter/font_awesome_flutter.dart';
// import 'package:property_management_system/core/utils/constants_seedra.dart';
// import 'package:property_management_system/core1/utils/size_utils.dart';
// import 'package:property_management_system/features/home/presentation/views/widgets/search_home_section.dart';
// import 'package:property_management_system/features/office/presentation/views/widgets/office_details_list_view_property.dart';

// void showSearchOverlay(BuildContext context) {
//   showGeneralDialog(
//     context: context,
//     barrierDismissible: true,
//     barrierLabel: "Search",
//     barrierColor: Colors.black.withOpacity(0.6),
//     transitionDuration: const Duration(milliseconds: 400),
//     pageBuilder: (context, _, __) => const _SearchOverlay(),
//   );
// }

// class _SearchOverlay extends StatelessWidget {
//   const _SearchOverlay();

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.transparent,
//       body: SafeArea(
//         child: Padding(
//           padding: EdgeInsets.only(top: 15.h),
//           child: Stack(
//             alignment: Alignment.topCenter,
//             children: [
//               Padding(
//                 padding: EdgeInsets.only(
//                   top: 45.h,
//                   left: 16.h,
//                   right: 16.h,
//                   bottom: 16.h,
//                 ),
//                 child: Material(
//                   borderRadius: const BorderRadius.only(
//                     topRight: Radius.circular(20),
//                     bottomLeft: Radius.circular(20),
//                   ),
//                   color: Colors.white.withOpacity(0.9),
//                   child: Padding(
//                     padding: EdgeInsets.symmetric(
//                       horizontal: 5.h,
//                       vertical: 12.h,
//                     ),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         SizedBox(height: 20.h),
//                         SearchHomeSection(
//                           horizontal: 16.h,
//                           vertical: 0.h,
//                           onSearch: (query) {},
//                         ),
//                         SizedBox(height: 20.h),
//                         const Expanded(child: OfficeDetailsListViewProperty()),
//                       ],
//                     ),
//                   ),
//                 ),
//               ),
//               Positioned(
//                 top: 0.h,
//                 child: ClipRect(
//                   child: Align(
//                     alignment: Alignment.topCenter,
//                     heightFactor: 0.5,
//                     child: CircleAvatar(
//                       radius: 45.h,
//                       backgroundColor: Colors.white.withOpacity(0.9),
//                     ),
//                   ),
//                 ),
//               ),
//               Positioned(
//                 top: 7.h,
//                 child: ClipRect(
//                   child: Icon(FontAwesomeIcons.search, size: 45.h, color: red),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
