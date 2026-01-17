// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter/material.dart';
//
// import '../../../main.dart';
//
// void showSnackBar(String message, {BuildContext? context}) {
//   if (scaffoldMessengerKey != null &&
//       scaffoldMessengerKey!.currentContext != null) {
//     // final textColor = context != null
//     //     ? AppThemeExtension(context).textPrimary
//     //     : const Color(0xFF111111);
//     // final backgroundColor =
//     //     context != null ? AppThemeExtension(context).surface : Colors.white;
//
//     scaffoldMessengerKey.currentState?.showSnackBar(
//       SnackBar(
//         content: Row(
//           children: [
//             Icon(
//               Icons.info_outline,
//               color: textColor,
//               size: 24,
//             ),
//             const SizedBox(width: 8),
//             Expanded(
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(message,
//                       style: AppStyles.instance.mediumBoldText
//                           .copyWith(color: textColor)),
//                 ],
//               ),
//             ),
//           ],
//         ),
//         duration: const Duration(seconds: 4),
//         behavior: SnackBarBehavior.floating,
//         backgroundColor: backgroundColor,
//         dismissDirection: DismissDirection.startToEnd,
//         shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.all(Radius.circular(16))),
//         margin: const EdgeInsets.only(left: 16, right: 16, bottom: 16),
//         elevation: 4, // تأثير ظل بسيط
//       ),
//     );
//   }
// }
//
// void showSnackBarWithContext(BuildContext context, String message) {
//   final overlay = Overlay.of(context);
//   final overlayEntry = OverlayEntry(
//     builder: (context) => Positioned(
//       bottom: 50,
//       left: 16,
//       right: 16,
//       child: Material(
//         color: Colors.transparent,
//         child: Container(
//           padding: const EdgeInsets.all(12),
//           decoration: BoxDecoration(
//             color: context.colors.surface,
//             borderRadius: BorderRadius.circular(16),
//             boxShadow: [
//               BoxShadow(
//                 color: context.colors.shadowColor.withOpacity(0.26),
//                 blurRadius: 4,
//                 offset: Offset(0, 2),
//               )
//             ],
//           ),
//           child: Row(
//             children: [
//               Icon(Icons.info_outline,
//                   color: context.colors.textPrimary, size: 24),
//               const SizedBox(width: 8),
//               Expanded(
//                 child: Text(
//                   message,
//                   style: AppStyles.instance.mediumBoldText
//                       .copyWith(color: context.colors.textPrimary),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     ),
//   );
//
//   overlay.insert(overlayEntry);
//
//   Future.delayed(const Duration(seconds: 4), () {
//     overlayEntry.remove();
//   });
// }
//
// void showCustomSnackBarSuccessful({
//   required BuildContext context,
//   required String title,
//   String? disc,
// }) {
//   final snackBar = SnackBar(
//     backgroundColor: Colors.transparent,
//     elevation: 0,
//     behavior: SnackBarBehavior.floating,
//     margin: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//     content: Container(
//       padding: EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: context.secondary.withOpacity(0.8),
//         borderRadius: BorderRadius.circular(16),
//         border: Border.all(color: context.primary.withOpacity(0.3)),
//         boxShadow: [
//           BoxShadow(
//             color: context.colors.secondary.withOpacity(0.8),
//             blurRadius: 10,
//             spreadRadius: 2,
//           ),
//         ],
//       ),
//       child: Row(
//         children: [
//           AnimatedContainer(
//             duration: Duration(milliseconds: 500),
//             padding: EdgeInsets.all(8),
//             decoration: BoxDecoration(
//               color: context.colors.success.withOpacity(0.8),
//               shape: BoxShape.circle,
//             ),
//             child: Icon(Icons.check, color: context.colors.onSuccess, size: 24),
//           ),
//           SizedBox(width: 12),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 Text(
//                   title,
//                   style: TextStyle(
//                     color: context.colors.onPrimary,
//                     fontWeight: FontWeight.bold,
//                     fontSize: 18,
//                   ),
//                 ),
//                 if (disc != null)
//                   Padding(
//                     padding: EdgeInsets.only(top: 4),
//                     child: Text(
//                       disc,
//                       style: TextStyle(
//                         color: context.colors.onPrimary.withOpacity(0.7),
//                         fontSize: 16,
//                       ),
//                     ),
//                   ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     ),
//     duration: Duration(seconds: 4),
//   );
//
//   ScaffoldMessenger.of(context).showSnackBar(snackBar);
// }
