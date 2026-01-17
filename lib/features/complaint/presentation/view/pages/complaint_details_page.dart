import 'package:flutter/material.dart';
import 'package:people_voice/core/resource/sizes/app_sizes.dart';
import 'package:people_voice/core/resource/sizes/app_styles.dart';
import 'package:people_voice/core/theme/theme.dart';
import 'package:people_voice/features/complaint/data/model/complaint_model.dart';

class ComplaintDetailsPage extends StatelessWidget {
  final ComplaintModel complaint;

  const ComplaintDetailsPage({super.key, required this.complaint});

  Color _getStatusColor(BuildContext context, String? status) {
    if (status == null) return context.greyBorder;

    final statusLower = status.toLowerCase().trim();

    switch (statusLower) {
      case 'جديدة':
        return context.grey;
      case 'قيد المعالجة':
        return context.gold;
      case 'بانتظار معلومات اضافية':
        return context.blue3;
      case 'منجزة':
        return context.success;
      case 'مرفوضة':
        return context.red2;

      default:
        return context.greyBorder;
    }
  }

  IconData _getStatusIcon(String? status) {
    if (status == null) return Icons.info;

    final statusLower = status.toLowerCase().trim();

    switch (statusLower) {
      case 'جديدة':
        return Icons.hourglass_empty;
      case 'قيد المعالجة':
        return Icons.hourglass_bottom_outlined;
      case 'بانتظار معلومات اضافية':
        return Icons.hourglass_bottom_outlined;
      case 'منجزة':
        return Icons.check;
      case 'مرفوضة':
        return Icons.cancel;
      default:
        return Icons.info;
    }
  }

  String _formatDate(DateTime? dateTime) {
    if (dateTime == null) return 'غير محدد';
    return '${dateTime.day}/${dateTime.month}/${dateTime.year}';
  }

  @override
  Widget build(BuildContext context) {
    final statusColor = _getStatusColor(context, complaint.status);
    final statusIcon = _getStatusIcon(complaint.status);

    return Scaffold(
        backgroundColor: context.background,
        appBar: AppBar(
          backgroundColor: context.appBarBackground,
          elevation: 0,
          leading: IconButton(
            icon: Icon(Icons.arrow_back, color: context.textPrimary),
            onPressed: () => Navigator.pop(context),
          ),
        ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Status Card at the top
            Container(
              width: double.infinity,
              margin: EdgeInsets.all(AppSizes.instance.largePadding),
              padding: EdgeInsets.all(AppSizes.instance.largePadding),
              decoration: BoxDecoration(
                color: context.cardBackground,
                borderRadius: BorderRadius.circular(
                  AppSizes.instance.mediumRadius,
                ),
                boxShadow: [
                  BoxShadow(
                    color: context.shadowColor.withOpacity(0.05),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Status badge
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: AppSizes.instance.mediumPadding,
                      vertical: AppSizes.instance.smallPadding,
                    ),
                    decoration: BoxDecoration(
                      color: statusColor.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(
                        AppSizes.instance.superLargeRadius,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(statusIcon, size: 20, color: statusColor),
                        SizedBox(width: AppSizes.instance.smallPadding),
                        Text(
                          complaint.status ?? 'غير محدد',
                          style: AppStyles.instance.mediumText.copyWith(
                            color: statusColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Complaint ID
                  Text(
                    '#${complaint.id ?? 'N/A'}',
                    style: AppStyles.instance.largeBoldText.copyWith(
                      color: context.primary,
                    ),
                  ),
                ],
              ),
            ),

            // Main Content Card
            Container(
              width: double.infinity,
              margin: EdgeInsets.symmetric(
                horizontal: AppSizes.instance.largePadding,
              ),
              padding: EdgeInsets.all(AppSizes.instance.largePadding),
              decoration: BoxDecoration(
                color: context.cardBackground,
                borderRadius: BorderRadius.circular(
                  AppSizes.instance.mediumRadius,
                ),
                boxShadow: [
                  BoxShadow(
                    color: context.shadowColor.withOpacity(0.05),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Category Section
                  _buildInfoSection(
                    context: context,
                    icon: Icons.category,
                    title: 'الفئة',
                    value: complaint.governmentEntity,
                  ),
                  SizedBox(height: AppSizes.instance.mediumPadding),
                  Divider(color: context.divider),
                  SizedBox(height: AppSizes.instance.mediumPadding),

                  // Governorate Section
                  _buildInfoSection(
                    context: context,
                    icon: Icons.location_city,
                    title: 'المحافظة',
                    value: complaint.governorate,
                  ),
                  SizedBox(height: AppSizes.instance.mediumPadding),
                  Divider(color: context.divider),
                  SizedBox(height: AppSizes.instance.mediumPadding),

                  // Location Section (if available)
                  if (complaint.location != null &&
                      complaint.location!.isNotEmpty)
                    Column(
                      children: [
                        _buildInfoSection(
                          context: context,
                          icon: Icons.location_on,
                          title: 'الموقع',
                          value: complaint.location!,
                        ),
                        SizedBox(height: AppSizes.instance.mediumPadding),
                        Divider(color: context.divider),
                        SizedBox(height: AppSizes.instance.mediumPadding),
                      ],
                    ),

                  // Description Section
                  _buildDescriptionSection(context, complaint.description),
                  SizedBox(height: AppSizes.instance.mediumPadding),
                  Divider(color: context.divider),
                  SizedBox(height: AppSizes.instance.mediumPadding),

                  // Dates Section
                  _buildInfoSection(
                    context: context,
                    icon: Icons.calendar_today,
                    title: 'تاريخ الإنشاء',
                    value: _formatDate(complaint.createdAt),
                  ),
                  if (complaint.updatedAt != null) ...[
                    SizedBox(height: AppSizes.instance.mediumPadding),
                    _buildInfoSection(
                      context: context,
                      icon: Icons.update,
                      title: 'آخر تحديث',
                      value: _formatDate(complaint.updatedAt),
                    ),
                  ],
                ],
              ),
            ),

            // Images Section (if available)
            if (complaint.images != null && complaint.images!.isNotEmpty) ...[
              SizedBox(height: AppSizes.instance.largePadding),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: AppSizes.instance.largePadding,
                ),
                child: Text(
                  'الصور المرفقة',
                  style: AppStyles.instance.mediumBoldText.copyWith(
                    color: context.textPrimary,
                  ),
                ),
              ),
              SizedBox(height: AppSizes.instance.mediumPadding),
              SizedBox(
                height: 200,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: EdgeInsets.symmetric(
                    horizontal: AppSizes.instance.largePadding,
                  ),
                  itemCount: complaint.images!.length,
                  itemBuilder: (context, index) {
                    return Container(
                      margin: EdgeInsets.only(
                        right: AppSizes.instance.mediumPadding,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(
                          AppSizes.instance.mediumRadius,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: context.shadowColor.withOpacity(0.1),
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(
                          AppSizes.instance.mediumRadius,
                        ),
                        child: Image.network(
                          "http://10.65.1.69/"+complaint.images![index],
                          width: 200,
                          height: 200,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              width: 200,
                              height: 200,
                              color: context.greyBorder,
                              child: Icon(
                                Icons.broken_image,
                                size: 50,
                                color: context.textSecondary,
                              ),
                            );
                          },
                          loadingBuilder: (context, child, loadingProgress) {
                            if (loadingProgress == null) return child;
                            return Container(
                              width: 200,
                              height: 200,
                              color: context.greyBorder,
                              child: Center(
                                child: CircularProgressIndicator(
                                  value:
                                      loadingProgress.expectedTotalBytes != null
                                      ? loadingProgress.cumulativeBytesLoaded /
                                            loadingProgress.expectedTotalBytes!
                                      : null,
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],

            // Attachments Section (if available)
            if (complaint.attachments != null &&
                complaint.attachments!.isNotEmpty) ...[
              SizedBox(height: AppSizes.instance.extraLargeMargin),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: AppSizes.instance.largePadding,
                ),
                child: Text(
                  'المرفقات',
                  style: AppStyles.instance.mediumBoldText.copyWith(
                    color: context.textPrimary,
                  ),
                ),
              ),
              SizedBox(height: AppSizes.instance.mediumPadding),
              ...complaint.attachments!.map(
                (attachment) => Container(
                  margin: EdgeInsets.symmetric(
                    horizontal: AppSizes.instance.largePadding,
                    vertical: AppSizes.instance.smallPadding,
                  ),
                  padding: EdgeInsets.all(AppSizes.instance.mediumPadding),
                  decoration: BoxDecoration(
                    color: context.cardBackground,
                    borderRadius: BorderRadius.circular(
                      AppSizes.instance.mediumRadius,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: context.shadowColor.withOpacity(0.05),
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.attach_file, color: context.primary),
                      SizedBox(width: AppSizes.instance.mediumPadding),
                      Expanded(
                        child: Text(
                          attachment.split('/').last,
                          style: AppStyles.instance.regularText,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],

            SizedBox(height: AppSizes.instance.extraLargeMargin),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoSection({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: EdgeInsets.all(AppSizes.instance.smallPadding),
          decoration: BoxDecoration(
            color: context.primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(AppSizes.instance.smallRadius),
          ),
          child: Icon(icon, color: context.primary, size: 24),
        ),
        SizedBox(width: AppSizes.instance.mediumPadding),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: AppStyles.instance.smallText.copyWith(
                  color: context.textSecondary,
                ),
              ),
              SizedBox(height: AppSizes.instance.tinyPadding),
              Text(
                value,
                style: AppStyles.instance.regularBoldText.copyWith(
                  color: context.textPrimary,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDescriptionSection(BuildContext context, String description) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: EdgeInsets.all(AppSizes.instance.smallPadding),
              decoration: BoxDecoration(
                color: context.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(
                  AppSizes.instance.smallRadius,
                ),
              ),
              child: Icon(
                Icons.description,
                color: context.primary,
                size: 24,
              ),
            ),
            SizedBox(width: AppSizes.instance.mediumPadding),
            Text(
              'الوصف',
              style: AppStyles.instance.mediumBoldText.copyWith(
                color: context.textPrimary,
              ),
            ),
          ],
        ),
        SizedBox(height: AppSizes.instance.mediumPadding),
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(AppSizes.instance.mediumPadding),
          decoration: BoxDecoration(
            color: context.surfaceVariant,
            borderRadius: BorderRadius.circular(AppSizes.instance.smallRadius),
          ),
          child: Text(
            description,
            style: AppStyles.instance.regularText.copyWith(
              color: context.textPrimary,
              height: 1.6,
            ),
          ),
        ),
      ],
    );
  }
}
