import 'package:flutter/material.dart';
import 'package:people_voice/core/managers/route/navigator_manager.dart';
import 'package:people_voice/core/resource/constants/route_const.dart';
import 'package:people_voice/core/resource/sizes/app_sizes.dart';
import 'package:people_voice/core/resource/sizes/app_styles.dart';
import 'package:people_voice/core/theme/theme.dart';
import 'package:people_voice/features/complaint/data/model/complaint_model.dart';
import 'package:people_voice/features/complaint/presentation/provider/complaint_provider.dart';
import 'package:people_voice/features/complaint/presentation/view/pages/complaint_details_page.dart';
import 'package:people_voice/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:provider/provider.dart';

class ComplaintCardWidget extends StatelessWidget {
  final ComplaintModel complaint;
  final bool showActions;

  const ComplaintCardWidget({
    super.key,
    required this.complaint,
    this.showActions = true,
  });

  String _formatTimeAgo(DateTime? dateTime, BuildContext context) {
    if (dateTime == null) return '';

    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inDays > 0) {
      if (difference.inDays == 1) {
        return LocaleKeys.ago_day.tr();
      } else if (difference.inDays == 2) {
        return LocaleKeys.ago_two_days.tr();
      } else {
        return LocaleKeys.ago_days.tr().replaceAll('{days}', difference.inDays.toString());
      }
    } else if (difference.inHours > 0) {
      if (difference.inHours == 1) {
        return LocaleKeys.ago_hour.tr();
      } else {
        return LocaleKeys.ago_hours.tr().replaceAll('{hours}', difference.inHours.toString());
      }
    } else if (difference.inMinutes > 0) {
      if (difference.inMinutes == 1) {
        return LocaleKeys.ago_minute.tr().replaceAll('{minutes}', difference.inMinutes.toString());
      } else {
        return LocaleKeys.ago_minutes.tr().replaceAll('{minutes}', difference.inMinutes.toString());
      }
    } else {
      return LocaleKeys.now.tr();
    }
  }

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

  @override
  Widget build(BuildContext context) {
    final statusColor = _getStatusColor(context, complaint.status);
    final statusIcon = _getStatusIcon(complaint.status);
    final timeAgo = _formatTimeAgo(complaint.createdAt, context);

    return Container(
      height: 170,
      margin: EdgeInsets.only(
        top: AppSizes.instance.largePadding,
        bottom: AppSizes.instance.largePadding,
      ),
      padding: EdgeInsets.all(AppSizes.instance.largePadding),
      decoration: BoxDecoration(
        color: context.cardBackground,
        borderRadius: BorderRadius.circular(AppSizes.instance.smallRadius),
        boxShadow: [
          BoxShadow(
            color: context.shadowColor.withOpacity(0.06),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                '${LocaleKeys.complaint_number.tr()}: #${complaint.id} / $timeAgo',
                style: AppStyles.instance.smallText.copyWith(
                  color: context.textSecondary,
                ),
              ),
            ],
          ),
          Row(
            children: [
              Text(
                complaint.governmentEntity,
                style: AppStyles.instance.regularBoldText.copyWith(),
              ),
              Spacer(),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: AppSizes.instance.largePadding,
                  vertical: AppSizes.instance.smallPadding,
                ),
                decoration: BoxDecoration(
                  color: statusColor.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Row(
                  children: [
                    Icon(statusIcon, size: 10, color: statusColor),
                    SizedBox(width: 6),
                    Text(
                      complaint.status ?? LocaleKeys.waiting_for_additional_info.tr(),
                      style: AppStyles.instance.smallText.copyWith(
                        color: statusColor,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          Text(
            complaint.description,
            style: AppStyles.instance.regularText.copyWith(
              color: context.textPrimary,
              height: 1.4,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          SizedBox(height: 4),
          if (complaint.location != null && complaint.location!.isNotEmpty)
            Text(
              '${LocaleKeys.in_location.tr()}  ${complaint.location}',
              style: AppStyles.instance.regularText.copyWith(
                color: context.textPrimary,
              ),
            ),
          SizedBox(height: AppSizes.instance.largePadding),
          if (showActions)
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ComplaintDetailsPage(complaint: complaint),
                  ),
                );
              },
              child: Row(
                children: [
                  _ActionIcon(
                    icon: Icons.edit_outlined,
                    color: context.primary,
                    onTap: () {
                      AppNavigator.instance.push(
                        name: RouteConst.submitComplaint,
                        extra: complaint.id,
                      );
                    },
                  ),
                  SizedBox(width: 5),
                  Consumer<ComplaintProvider>(
                    builder: (context, state, child) {
                      return _ActionIcon(
                        icon: Icons.delete_outline,
                        color: context.error,
                        onTap: () {
                          showDialog(
                            context: context,
                            builder: (dialogContext) {
                              return AlertDialog(
                                title: Text(LocaleKeys.confirm_delete.tr()),
                                content: Text(
                                  LocaleKeys.delete_complaint_question.tr(),
                                ),
                                actions: [
                                  TextButton(
                                    onPressed: () => Navigator.pop(dialogContext),
                                    child: Text(LocaleKeys.cancel.tr()),
                                  ),
                                  TextButton(
                                    onPressed: () {
                                      Navigator.pop(dialogContext);
                                      state.deleteComplaints(complaint.id!);
                                    },
                                    child: Text(
                                      LocaleKeys.delete.tr(),
                                      style: TextStyle(color: context.error),
                                    ),
                                  ),
                                ],
                              );
                            },
                          );
                        },
                      );
                    },
                  ),
                  Spacer(),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ComplaintDetailsPage(complaint: complaint),
                        ),
                      );
                    },
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          LocaleKeys.view_details.tr(),
                          style: AppStyles.instance.regularText.copyWith(
                            color: context.textPrimary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(width: 6),
                        Icon(
                          Icons.chevron_right,
                          size: 22,
                          color: context.textPrimary,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            )
          else
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ComplaintDetailsPage(complaint: complaint),
                  ),
                );
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    LocaleKeys.view_details.tr(),
                    style: AppStyles.instance.regularText.copyWith(
                      color: context.textPrimary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(width: 6),
                  Icon(
                    Icons.chevron_right,
                    size: 22,
                    color: context.textPrimary,
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _ActionIcon extends StatelessWidget {
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _ActionIcon({
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: color.withOpacity(0.12),
          borderRadius: BorderRadius.circular(AppSizes.instance.smallRadius),
        ),
        child: Icon(icon, size: 18, color: color),
      ),
    );
  }
}
