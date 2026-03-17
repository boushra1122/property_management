// import 'package:flutter/material.dart';
// import 'package:property_management/core/utils/constants_seedra.dart';
// import 'package:property_management/core/utils/styles.dart';
// import 'package:property_management/core1/utils/size_utils.dart';
// import 'package:property_management/features/office/presentation/views/widgets/star_rating.dart';

// class HomeInfoOfficeSection extends StatelessWidget {
//   const HomeInfoOfficeSection({
//     super.key,
//     required this.officeName,
//     required this.state,
//     required this.city,
//     required this.followersCount,
//     required this.rate,
//   });
//   final String officeName;
//   final String state;
//   final String city;
//   final int followersCount;
//   final double rate;
//   @override
//   Widget build(BuildContext context) {
//     return Positioned.fill(
//       child: Align(
//         alignment: Alignment.bottomCenter,
//         child: FractionallySizedBox(
//           heightFactor: 0.3,
//           child: Container(
//             padding: EdgeInsets.symmetric(horizontal: 6.h),
//             decoration: BoxDecoration(
//               gradient: LinearGradient(colors: kListColor3).withOpacity(0.8),
//               // color: shadowColor,
//               border: Border.all(color: lightGreen),
//             ),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       Text(
//                         officeName,
//                         style: Styles.styleBold16.copyWith(
//                           fontWeight: FontWeight.w900,
//                         ),
//                         overflow: TextOverflow.ellipsis,
//                         maxLines: 1,
//                         softWrap: false,
//                       ),
//                       Text(
//                         '$state,$city',
//                         style: Styles.styleRegular13.copyWith(
//                           fontWeight: FontWeight.w600,
//                         ),
//                         overflow: TextOverflow.ellipsis,
//                         maxLines: 1,
//                         softWrap: false,
//                       ),
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           StarRating(rating: rate),
//                           Text(
//                             'followers : $followersCount',
//                             style: Styles.styleRegular14.copyWith(
//                               fontWeight: FontWeight.w700,
//                               color: red,
//                             ),
//                             overflow: TextOverflow.ellipsis,
//                             maxLines: 1,
//                             softWrap: false,
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
