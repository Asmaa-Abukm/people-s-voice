import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:people_voice/core/enums/api_method.dart';
import 'package:people_voice/core/resource/constants/app_constants.dart';
import 'package:people_voice/core/services/api_service.dart';
import 'package:people_voice/features/complaint/data/model/complaint_model.dart';
import 'package:people_voice/features/complaint/data/model/complaint_response_model.dart';
import 'package:people_voice/features/complaint/data/model/complaint_with_history_model.dart';
import 'package:people_voice/features/complaint/data/model/complaints_list_response_model.dart';

abstract class BaseComplaintRemoteDataSource {
  Future<Either<String?, ComplaintModel>> submitComplaint({
    required String description,
    required String governorate,
    required String governmentEntity,
    String? location,
    List<File>? images,
    List<File>? attachments,
  });

  Future<Either<String?, ComplaintsListResponseModel>> getAllComplaints({
    int page = 1,
    int pageSize = 10,
  });

  Future<Either<String?, ComplaintModel>> updateComplaint({
    required int complaintId,
    String? description,
    List<File>? images,
    List<File>? attachments,
  });

  Future<Either<String?, bool>> deleteComplaint({required int complaintId});

  Future<Either<String?, ComplaintWithHistoryModel>> getComplaintHistory({
    required int complaintId,
  });
}

class ComplaintRemoteDataSource implements BaseComplaintRemoteDataSource {
  @override
  Future<Either<String?, ComplaintModel>> submitComplaint({
    required String description,
    required String governorate,
    required String governmentEntity,
    String? location,
    List<File>? images,
    List<File>? attachments,
  }) async {
    final formData = FormData();

    // Add text fields
    formData.fields.add(MapEntry('description', description));
    formData.fields.add(MapEntry('governorate', governorate));
    formData.fields.add(MapEntry('government_entity', governmentEntity));

    if (location != null && location.isNotEmpty) {
      formData.fields.add(MapEntry('location', location));
    }

    // Add images
    if (images != null && images.isNotEmpty) {
      for (var image in images) {
        final fileName = image.path.split('/').last;
        formData.files.add(
          MapEntry(
            'images',
            await MultipartFile.fromFile(image.path, filename: fileName),
          ),
        );
      }
    }

    // Add attachments
    if (attachments != null && attachments.isNotEmpty) {
      for (var attachment in attachments) {
        final fileName = attachment.path.split('/').last;
        formData.files.add(
          MapEntry(
            'attachments',
            await MultipartFile.fromFile(attachment.path, filename: fileName),
          ),
        );
      }
    }

    final result = await ApiService.instance.makeRequest(
      method: ApiMethod.post,
      endPoint: AppConstants.endPoints.createComplaint,
      formData: formData,
    );

    return result.fold((l) => Left(l), (r) {
      try {
        final responseModel = ComplaintResponseModel(
          message: '',
          complaint: ComplaintModel(
            description: description,
            governorate: governorate,
            governmentEntity: governmentEntity,
          ),
        );
        return Right(responseModel.complaint);
      } catch (e) {
        return Left('خطأ في معالجة البيانات: ${e.toString()}');
      }
    });
  }

  @override
  Future<Either<String?, ComplaintsListResponseModel>> getAllComplaints({
    int page = 1,
    int pageSize = 10,
  }) async {
    final result = await ApiService.instance.makeRequest(
      method: ApiMethod.get,
      endPoint: "complaint/my-complaints?page=$page&pageSize=$pageSize",
    );

    return result.fold((l) => Left(l), (r) {
      try {
        final responseModel = ComplaintsListResponseModel.fromJson(
          r as Map<String, dynamic>,
        );
        return Right(responseModel);
      } catch (e) {
        return Left('خطأ في معالجة البيانات: ${e.toString()}');
      }
    });
  }

  @override
  Future<Either<String?, ComplaintModel>> updateComplaint({
    required int complaintId,
    String? description,
    List<File>? images,
    List<File>? attachments,
  }) async {
    final formData = FormData();

    // Add text fields
    if (description != null && description.isNotEmpty) {
      formData.fields.add(MapEntry('description', description));
    }

    // Add images
    if (images != null && images.isNotEmpty) {
      for (var image in images) {
        final fileName = image.path.split('/').last;
        formData.files.add(
          MapEntry(
            'images',
            await MultipartFile.fromFile(image.path, filename: fileName),
          ),
        );
      }
    }

    // Add attachments
    if (attachments != null && attachments.isNotEmpty) {
      for (var attachment in attachments) {
        final fileName = attachment.path.split('/').last;
        formData.files.add(
          MapEntry(
            'attachments',
            await MultipartFile.fromFile(attachment.path, filename: fileName),
          ),
        );
      }
    }

    final result = await ApiService.instance.makeRequest(
      method: ApiMethod.put,
      endPoint:
          '${AppConstants.endPoints.updateComplaintForCitizen}/$complaintId',
      formData: formData,
    );

    return result.fold((l) => Left(l), (r) {
      try {
        final responseModel = ComplaintResponseModel(
          message: '',
          complaint: ComplaintModel(
            id: complaintId,
            description: description ?? '',
            governorate: '', // Will be updated from actual response
            governmentEntity: '', // Will be updated from actual response
          ),
        );
        return Right(responseModel.complaint);
      } catch (e) {
        return Left('خطأ في معالجة البيانات: ${e.toString()}');
      }
    });
  }

  @override
  Future<Either<String?, bool>> deleteComplaint({
    required int complaintId,
  }) async {
    final result = await ApiService.instance.makeRequest(
      method: ApiMethod.delete,
      endPoint:
          '${AppConstants.endPoints.deleteComplaintForCitizen}/$complaintId',
    );

    return result.fold((l) => Left(l), (r) {
      try {
        // Assuming successful deletion returns a success response
        return Right(true);
      } catch (e) {
        return Left('خطأ في معالجة البيانات: ${e.toString()}');
      }
    });
  }

  @override
  Future<Either<String?, ComplaintWithHistoryModel>> getComplaintHistory({
    required int complaintId,
  }) async {
    final result = await ApiService.instance.makeRequest(
      method: ApiMethod.get,
      endPoint: '${AppConstants.endPoints.complaintHistory}/$complaintId',
    );

    return result.fold((l) => Left(l), (r) {
      try {
        final responseData = r as Map<String, dynamic>;
        // Backend returns { success: true, complaint: {...}, history: [...] }
        final responseModel = ComplaintWithHistoryModel.fromJson({
          'complaint': responseData['complaint'],
          'history': responseData['history'],
        });
        return Right(responseModel);
      } catch (e) {
        return Left('خطأ في معالجة البيانات: ${e.toString()}');
      }
    });
  }
}

//
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:people_voice/core/enums/controller_status.dart';
// import 'package:people_voice/core/managers/route/navigator_manager.dart';
// import 'package:people_voice/core/resource/constants/route_const.dart';
// import 'package:people_voice/core/resource/sizes/app_sizes.dart';
// import 'package:people_voice/core/resource/sizes/app_styles.dart';
// import 'package:people_voice/core/theme/theme.dart';
// import 'package:people_voice/core/widgets/custom_app_bar.dart';
// import 'package:people_voice/generated/locale_keys.g.dart';
// import 'package:easy_localization/easy_localization.dart';
// import 'package:people_voice/features/complaint/data/model/complaint_model.dart';
// import 'package:people_voice/features/complaint/presentation/bloc/complaint_provider.dart';
// import 'package:people_voice/features/complaint/presentation/view/pages/complaint_details_page.dart';
// import 'package:provider/provider.dart';
//
// import '../../../../../core/locale/language_provider.dart';
//
// class MainPage extends StatefulWidget {
//   const MainPage({super.key});
//
//   @override
//   State<MainPage> createState() => _MainPageState();
// }
//
// class _MainPageState extends State<MainPage> {
//   final ScrollController _scrollController = ScrollController();
//
//   @override
//   void initState() {
//     super.initState();
//     _scrollController.addListener(_onScroll);
//   }
//
//   @override
//   void dispose() {
//     _scrollController.dispose();
//     super.dispose();
//   }
//
//   void _onScroll() {
//     if (_scrollController.position.pixels >=
//         _scrollController.position.maxScrollExtent * 0.8) {
//       final provider = Provider.of<ComplaintProvider>(context, listen: false);
//       if (provider.hasNextPage && !provider.isLoadingMore) {
//         provider.fetchMoreComplaints();
//       }
//     }
//   }
//
//   String _formatTimeAgo(DateTime? dateTime, BuildContext context) {
//     if (dateTime == null) return '';
//
//     final now = DateTime.now();
//     final difference = now.difference(dateTime);
//
//     if (difference.inDays > 0) {
//       if (difference.inDays == 1) {
//         return LocaleKeys.ago_day.tr();
//       } else if (difference.inDays == 2) {
//         return LocaleKeys.ago_two_days.tr();
//       } else {
//         return LocaleKeys.ago_days.tr().replaceAll('{days}', difference.inDays.toString());
//       }
//     } else if (difference.inHours > 0) {
//       if (difference.inHours == 1) {
//         return LocaleKeys.ago_hour.tr();
//       } else {
//         return LocaleKeys.ago_hours.tr().replaceAll('{hours}', difference.inHours.toString());
//       }
//     } else if (difference.inMinutes > 0) {
//       if (difference.inMinutes == 1) {
//         return LocaleKeys.ago_minute.tr().replaceAll('{minutes}', difference.inMinutes.toString());
//       } else {
//         return LocaleKeys.ago_minutes.tr().replaceAll('{minutes}', difference.inMinutes.toString());
//       }
//     } else {
//       return LocaleKeys.now.tr();
//     }
//   }
//
//   Color _getStatusColor(BuildContext context, String? status) {
//     if (status == null) return context.greyBorder;
//
//     final statusLower = status.toLowerCase().trim();
//
//     switch (statusLower) {
//       case 'جديدة':
//         return context.grey;
//       case 'قيد المعالجة':
//         return context.gold;
//       case 'بانتظار معلومات اضافية':
//         return context.blue3;
//       case 'منجزة':
//         return context.success;
//       case 'مرفوضة':
//         return context.red2;
//
//       default:
//         return context.greyBorder;
//     }
//   }
//
//   IconData _getStatusIcon(String? status) {
//     if (status == null) return Icons.info;
//
//     final statusLower = status.toLowerCase().trim();
//
//     switch (statusLower) {
//       case 'جديدة':
//         return Icons.hourglass_empty;
//
//       case 'قيد المعالجة':
//         return Icons.hourglass_bottom_outlined;
//       case 'بانتظار معلومات اضافية':
//         return Icons.hourglass_bottom_outlined;
//
//       case 'منجزة':
//         return Icons.check;
//       case 'مرفوضة':
//         return Icons.cancel;
//       default:
//         return Icons.info;
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Consumer<LanguageProvider>(
//         builder: (context,provider,child){
//           return Consumer<ThemeNotifier>(
//             builder: (context, themeNotifier, child) {
//               return Scaffold(
//                 backgroundColor: context.background,
//                 appBar: const CustomAppBar(),
//                 body: Consumer<ComplaintProvider>(
//                   builder: (context, provider, child) {
//                     if (provider.getAllStatus == ControllerStatus.loading &&
//                         provider.complaints.isEmpty) {
//                       return const Center(child: CircularProgressIndicator());
//                     }
//
//                     if (provider.getAllStatus == ControllerStatus.error &&
//                         provider.complaints.isEmpty) {
//                       return Center(
//                         child: Column(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             Text(
//                               provider.getAllError!.message,
//                               style: AppStyles.instance.regularText.copyWith(
//                                 color: context.error,
//                               ),
//                             ),
//                             SizedBox(height: AppSizes.instance.mediumPadding),
//                             ElevatedButton(
//                               onPressed: () {
//                                 provider.fetchAllComplaints(isRefresh: true);
//                               },
//                               child: Text(LocaleKeys.try_again.tr()),
//                             ),
//                           ],
//                         ),
//                       );
//                     }
//
//                     final complaints = provider.complaints;
//
//                     // Calculate total items: welcome section + spacing + header + complaints + loading indicator
//                     final int headerItemsCount = 3; // welcome + spacing + header
//                     final int loadingIndicatorCount = provider.isLoadingMore ? 1 : 0;
//                     final int totalItems = headerItemsCount + complaints.length + loadingIndicatorCount;
//
//                     return RefreshIndicator(
//                       onRefresh: () async {
//                         await provider.fetchAllComplaints(isRefresh: true);
//                       },
//                       child: complaints.isEmpty && provider.getAllStatus == ControllerStatus.loaded
//                           ? SingleChildScrollView(
//                         physics: const AlwaysScrollableScrollPhysics(),
//                         child: Column(
//                           children: [
//                             _buildWelcomeSection(context),
//                             SizedBox(height: AppSizes.instance.extraLargeMargin),
//                             Center(
//                               child: Padding(
//                                 padding: EdgeInsets.all(AppSizes.instance.extraLargeMargin),
//                                 child: Text(
//                                   LocaleKeys.no_recent_complaints.tr(),
//                                   style: AppStyles.instance.regularText.copyWith(
//                                     color: context.textSecondary,
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       )
//                           : ListView.builder(
//                         controller: _scrollController,
//                         padding: EdgeInsets.zero,
//                         itemCount: totalItems,
//                         itemBuilder: (context, index) {
//                           // Welcome Section (index 0)
//                           if (index == 0) {
//                             return _buildWelcomeSection(context);
//                           }
//
//                           // Spacing after welcome section (index 1)
//                           if (index == 1) {
//                             return SizedBox(height: AppSizes.instance.extraLargeMargin);
//                           }
//
//                           // Section Header (index 2)
//                           if (index == 2) {
//                             return Padding(
//                               padding: EdgeInsets.symmetric(
//                                 horizontal: AppSizes.instance.largePadding,
//                               ),
//                               child: Padding(
//                                 padding: const EdgeInsets.symmetric(horizontal: 19),
//                                 child: Row(
//                                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                   children: [
//                                     Text(
//                                       LocaleKeys.recent_complaints.tr(),
//                                       style: AppStyles.instance.mediumBoldText.copyWith(
//                                         color: context.textPrimary,
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             );
//                           }
//
//                           // Complaints List (index 3 onwards)
//                           final complaintIndex = index - headerItemsCount;
//                           if (complaintIndex < complaints.length) {
//                             return Padding(
//                               padding: EdgeInsets.symmetric(
//                                 horizontal: AppSizes.instance.largePadding,
//                               ),
//                               child: _buildComplaintCard(
//                                 context,
//                                 complaints[complaintIndex],
//                               ),
//                             );
//                           }
//
//                           // Loading More Indicator (last item)
//                           if (complaintIndex == complaints.length &&
//                               provider.isLoadingMore) {
//                             return Padding(
//                               padding: EdgeInsets.all(AppSizes.instance.largePadding),
//                               child: const Center(child: CircularProgressIndicator()),
//                             );
//                           }
//
//                           return const SizedBox.shrink();
//                         },
//                       ),
//                     );
//                   },
//                 ),
//               );
//             },
//           );
//         }
//     );
//   }
//
//   Widget _buildWelcomeSection(BuildContext context) {
//     return Padding(
//       padding: EdgeInsets.all(AppSizes.instance.largePadding),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // Welcome heading
//           Text(
//             LocaleKeys.welcome.tr(),
//             style: AppStyles.instance.largeBoldText.copyWith(
//               color: context.textPrimary,
//               fontSize: AppSizes.instance.extraLargeFont,
//             ),
//           ),
//           SizedBox(height: AppSizes.instance.mediumPadding),
//           // Instructional text
//           Text(
//             LocaleKeys.welcome_message.tr(),
//             style: AppStyles.instance.regularText.copyWith(
//               color: context.textPrimary,
//             ),
//           ),
//           SizedBox(height: AppSizes.instance.extraLargeMargin),
//           // Submit Complaint Button with Plus Icon
//           Center(
//             child: SizedBox(
//               width: 224.w,
//               child: ElevatedButton(
//                 onPressed: () {
//                   AppNavigator.instance.push(name: RouteConst.submitComplaint,extra: 0);
//                 },
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: context.primary,
//                   foregroundColor: context.onPrimary,
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(
//                       AppSizes.instance.mediumRadius,
//                     ),
//                   ),
//                   elevation: 0,
//                   padding: EdgeInsets.symmetric(
//                     vertical: AppSizes.instance.mediumPadding,
//                   ),
//                 ),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Icon(Icons.add, color: context.onPrimary, size: 24),
//                     SizedBox(width: AppSizes.instance.smallPadding),
//                     Text(
//                       LocaleKeys.submit_complaint.tr(),
//                       style: AppStyles.instance.mediumBoldText.copyWith(
//                         color: context.onPrimary,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//
//   Widget _buildComplaintCard(BuildContext context, ComplaintModel complaint) {
//     final statusColor = _getStatusColor(context, complaint.status);
//     final statusIcon = _getStatusIcon(complaint.status);
//     final timeAgo = _formatTimeAgo(complaint.createdAt, context);
//
//     return Container(
//       height: 170,
//       margin: EdgeInsets.only(
//         top: AppSizes.instance.largePadding,
//         bottom: AppSizes.instance.largePadding,
//       ),
//       padding: EdgeInsets.all(AppSizes.instance.largePadding),
//       decoration: BoxDecoration(
//         color: context.cardBackground,
//         borderRadius: BorderRadius.circular(AppSizes.instance.smallRadius),
//         boxShadow: [
//           BoxShadow(
//             color: context.shadowColor.withOpacity(0.06),
//             blurRadius: 12,
//             offset: const Offset(0, 6),
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             children: [
//               Text(
//                 '${LocaleKeys.complaint_number.tr()}: #${complaint.id} / $timeAgo',
//                 style: AppStyles.instance.smallText.copyWith(
//                   color: context.textSecondary,
//                 ),
//               ),
//             ],
//           ),
//
//           // SizedBox(height: AppSizes.instance.largePadding),
//           Row(
//             children: [
//               Text(
//                 complaint.governmentEntity,
//                 style: AppStyles.instance.regularBoldText.copyWith(),
//               ),
//               Spacer(),
//               Container(
//                 padding: EdgeInsets.symmetric(
//                   horizontal: AppSizes.instance.largePadding,
//                   vertical: AppSizes.instance.smallPadding,
//                 ),
//                 decoration: BoxDecoration(
//                   color: statusColor.withOpacity(0.15),
//                   borderRadius: BorderRadius.circular(30),
//                 ),
//                 child: Row(
//                   children: [
//                     Icon(statusIcon, size: 10, color: statusColor),
//                     SizedBox(width: 6),
//                     Text(
//                       complaint.status ?? LocaleKeys.waiting_for_additional_info.tr(),
//                       style: AppStyles.instance.smallText.copyWith(
//                         color: statusColor,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//
//           // SizedBox(height: AppSizes.instance.smallPadding),
//           Text(
//             complaint.description,
//             style: AppStyles.instance.regularText.copyWith(
//               color: context.textPrimary,
//               height: 1.4,
//             ),
//             maxLines: 2,
//             overflow: TextOverflow.ellipsis,
//           ),
//
//           SizedBox(height: 4),
//
//           /// LOCATION
//           if (complaint.location != null && complaint.location!.isNotEmpty)
//             Text(
//               '${LocaleKeys.in_location.tr()}  ${complaint.location}',
//               style: AppStyles.instance.regularText.copyWith(
//                 color: context.textPrimary,
//               ),
//             ),
//
//           SizedBox(height: AppSizes.instance.largePadding),
//
//           GestureDetector(
//             onTap: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                   builder: (_) => ComplaintDetailsPage(complaint: complaint),
//                 ),
//               );
//             },
//             child: Row(
//               children: [
//                 /// EDIT BUTTON
//                 _ActionIcon(
//                   icon: Icons.edit_outlined,
//                   color: context.primary,
//                   onTap: () {
//                     AppNavigator.instance.push(
//                       name: RouteConst.submitComplaint,
//                       extra: complaint.id,
//                     );
//                   },
//                 ),
//
//                 SizedBox(width: 5),
//
//                 Consumer<ComplaintProvider>(
//                   builder: (context, state, child) {
//                     return _ActionIcon(
//                       icon: Icons.delete_outline,
//                       color: context.error,
//                       onTap: () {
//                         showDialog(
//                           context: context,
//                           builder: (dialogContext) {
//                             return AlertDialog(
//                               title: Text(LocaleKeys.confirm_delete.tr()),
//                               content: Text(
//                                 LocaleKeys.delete_complaint_question.tr(),
//                               ),
//                               actions: [
//                                 TextButton(
//                                   onPressed: () => Navigator.pop(dialogContext),
//                                   child: Text(LocaleKeys.cancel.tr()),
//                                 ),
//                                 TextButton(
//                                   onPressed: () {
//                                     Navigator.pop(dialogContext);
//                                     state.deleteComplaints(complaint.id!);
//                                   },
//                                   child: Text(
//                                     LocaleKeys.delete.tr(),
//                                     style: TextStyle(color: context.error),
//                                   ),
//                                 ),
//                               ],
//                             );
//                           },
//                         );
//                       },
//                     );
//                   },
//                 ),
//
//                 Spacer(),
//
//                 /// DETAILS
//                 GestureDetector(
//                   onTap: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                         builder: (_) =>
//                             ComplaintDetailsPage(complaint: complaint),
//                       ),
//                     );
//                   },
//                   child: Row(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       Text(
//                         LocaleKeys.view_details.tr(),
//                         style: AppStyles.instance.regularText.copyWith(
//                           color: context.textPrimary,
//                           fontWeight: FontWeight.w600,
//                         ),
//                       ),
//                       SizedBox(width: 6),
//
//                       Icon(
//                         Icons.chevron_right,
//                         size: 22,
//                         color: context.textPrimary,
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// class _ActionIcon extends StatelessWidget {
//   final IconData icon;
//   final Color color;
//   final VoidCallback onTap;
//
//   const _ActionIcon({
//     required this.icon,
//     required this.color,
//     required this.onTap,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         width: 36,
//         height: 36,
//         decoration: BoxDecoration(
//           color: color.withOpacity(0.12),
//           borderRadius: BorderRadius.circular(AppSizes.instance.smallRadius),
//         ),
//         child: Icon(icon, size: 18, color: color),
//       ),
//     );
//   }
// }
