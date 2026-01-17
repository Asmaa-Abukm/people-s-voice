// import 'package:flutter/material.dart';
// import 'package:bagit/core/managers/navigation_manager.dart';
// import 'package:bagit/core/them/app_them.dart';
// import 'app_sizes.dart';
//
// class AppDecoration {
//   BoxDecoration decorationBottomNavigationBar = BoxDecoration(
//     color: AppNavigator.instance.context.colorScheme.primary,
//     borderRadius: BorderRadius.vertical(
//         top: Radius.circular(AppSizes.instance.bottomNavRadius)),
//     boxShadow: [
//       BoxShadow(
//         color: Colors.grey.withOpacity(1),
//         spreadRadius: 3,
//         blurRadius: 10,
//         offset: const Offset(0, 3), // changes position of shadow
//       ),
//     ],
//   );
//
//   BoxDecoration cardDecoration = BoxDecoration(
//     color: AppNavigator.instance.context.colorScheme.primary,
//     borderRadius: BorderRadius.circular(16),
//     boxShadow: [
//       BoxShadow(
//         color: Colors.black.withOpacity(0.1),
//         spreadRadius: 2,
//         blurRadius: 10,
//         offset: const Offset(0, 4),
//       ),
//     ],
//   );
//   static AppDecoration? _instance;
//
//   AppDecoration._();
//
//   static AppDecoration get instance {
//     _instance ??= AppDecoration._();
//     return _instance!;
//   }
// }
