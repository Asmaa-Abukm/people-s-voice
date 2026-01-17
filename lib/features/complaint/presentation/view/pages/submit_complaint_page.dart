import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:people_voice/core/enums/controller_status.dart';
import 'package:people_voice/core/managers/route/navigator_manager.dart';
import 'package:people_voice/core/resource/sizes/app_sizes.dart';
import 'package:people_voice/core/resource/sizes/app_styles.dart';
import 'package:people_voice/core/theme/theme.dart';
import 'package:people_voice/core/widgets/custom_botton.dart';
import 'package:people_voice/core/widgets/custom_text_form_field.dart';
import 'package:people_voice/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:people_voice/features/complaint/presentation/provider/complaint_provider.dart';
import 'package:provider/provider.dart';
import 'dart:io';

import '../../../../../core/resource/constants/route_const.dart';

class SubmitComplaintPage extends StatefulWidget {
  final int? complaintId; // null means create, not null means edit

  const SubmitComplaintPage({super.key, this.complaintId});

  @override
  State<SubmitComplaintPage> createState() => _SubmitComplaintPageState();
}

class _SubmitComplaintPageState extends State<SubmitComplaintPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _governorateController = TextEditingController();
  final TextEditingController _governmentEntityController =
      TextEditingController();
  final TextEditingController _locationController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();

  String? _selectedGovernorate;
  String? _selectedGovernmentEntity;
  List<File> _selectedImages = [];
  List<File> _selectedAttachments = [];
  final ImagePicker _imagePicker = ImagePicker();

  ComplaintProvider? _provider;

  // Sample data - replace with actual API data
  final List<String> _governorates = [
    'دمشق',
    'حلب',
    'حمص',
    'حماة',
    'اللاذقية',
    'طرطوس',
    'درعا',
    'السويداء',
    'القامشلي',
    'دير الزور',
    'الرقة',
    'إدلب',
    'الحسكة',
  ];

  final List<String> _governmentEntities = [
    'كهرباء',
    'ماء',
    'صحة',
    'تعليم',
    'داخلية',
    'مالية',
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _provider = Provider.of<ComplaintProvider>(context, listen: false);
        _provider?.addListener(_handleProviderChanges);

        if (widget.complaintId != 0) {
          _provider?.getComplaintHistory(complaintId: widget.complaintId!);
        }
      }
    });
  }

  void _handleProviderChanges() {
    if (!mounted || _provider == null) return;

    final provider = _provider!;

    // Handle submit success
    if (provider.submitStatus == ControllerStatus.loaded) {
      provider.submitStatus = ControllerStatus.initial; // Reset immediately
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(LocaleKeys.complaint_sent_success.tr()),
          backgroundColor: context.successWithoutListen,
        ),
      );
      Future.delayed(const Duration(seconds: 1), () {
        if (mounted) {
          AppNavigator.instance.pushReplacementAll(name: RouteConst.home);
        }
      });
      return; // Prevent other handlers
    }

    // Handle submit error
    if (provider.submitStatus == ControllerStatus.error &&
        provider.submitError != null) {
      final errorMessage = provider.submitError!.message;
      provider.submitError = null;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(errorMessage), backgroundColor: context.errorWithoutListen),
      );
      return;
    }

    // Handle update success
    if (provider.updateStatus == ControllerStatus.loaded) {
      provider.updateStatus = ControllerStatus.initial; // Reset immediately
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(LocaleKeys.complaint_updated_success.tr()),
          backgroundColor: context.successWithoutListen,
        ),
      );
      Future.delayed(const Duration(milliseconds: 500), () {
        if (mounted && Navigator.canPop(context)) {
          AppNavigator.instance.pop();
        }
      });
      return; // Prevent other handlers
    }

    // Handle update error
    if (provider.updateStatus == ControllerStatus.error &&
        provider.updateError != null) {
      final errorMessage = provider.updateError!.message;
      provider.updateError = null;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(errorMessage), backgroundColor: context.errorWithoutListen),
      );
      return;
    }

    // Handle get history success - fill form (only once)
    if (provider.getHistoryStatus == ControllerStatus.loaded &&
        provider.complaintWithHistory != null &&
        _descriptionController.text.isEmpty) {
      final complaint = provider.complaintWithHistory!.complaint;
      _descriptionController.text = complaint.description;
      _locationController.text = complaint.location ?? '';
      _selectedGovernorate = complaint.governorate;
      _selectedGovernmentEntity = complaint.governmentEntity;
      setState(() {});
      return;
    }

    // Handle get history error
    if (provider.getHistoryStatus == ControllerStatus.error &&
        provider.getHistoryError != null) {
      final errorMessage = provider.getHistoryError!.message;
      provider.getHistoryError = null;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(errorMessage), backgroundColor: context.errorWithoutListen),
      );
    }
  }

  @override
  void dispose() {
    _provider?.removeListener(_handleProviderChanges);
    _governorateController.dispose();
    _governmentEntityController.dispose();
    _locationController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _pickImages() async {
    try {
      final List<XFile> images = await _imagePicker.pickMultiImage();
      if (images.isNotEmpty) {
        setState(() {
          _selectedImages = images.map((xFile) => File(xFile.path)).toList();
        });
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${LocaleKeys.image_selection_error.tr()}: $e')),
      );
    }
  }

  Future<void> _pickAttachments() async {
    try {
      final XFile? file = await _imagePicker.pickImage(
        source: ImageSource.gallery,
      );
      if (file != null) {
        setState(() {
          _selectedAttachments.add(File(file.path));
        });
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${LocaleKeys.file_selection_error.tr()}: $e')),
      );
    }
  }

  void _removeImage(int index) {
    setState(() {
      _selectedImages.removeAt(index);
    });
  }

  void _removeAttachment(int index) {
    setState(() {
      _selectedAttachments.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.background,
      appBar: AppBar(
        backgroundColor: context.appBarBackground,
        elevation: 0,
        title: Text(
          widget.complaintId == 0
              ? LocaleKeys.submit_complaint.tr()
              : LocaleKeys.edit_complaint.tr(),
          style: AppStyles.instance.largeBoldText.copyWith(fontSize: 20),
        ),
        centerTitle: true,
      ),
      body: Consumer<ComplaintProvider>(
        builder: (context, provider, child) {
          return SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: AppSizes.instance.largePadding,
            ),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: AppSizes.instance.mediumPadding),

                  // Subtitle
                  Text(
                    LocaleKeys.fill_form.tr(),
                    style: AppStyles.instance.regularText.copyWith(
                      color: context.textSecondary,
                    ),
                    textAlign: TextAlign.center,
                  ),

                  SizedBox(height: AppSizes.instance.extraLargeMargin),

                  // Governorate Field (Required)
                  _buildDropdownField(
                    hint: LocaleKeys.governorate.tr(),
                    value: _selectedGovernorate,
                    items: _governorates,
                    onChanged: (value) =>
                        setState(() => _selectedGovernorate = value),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return LocaleKeys.select_governorate.tr();
                      }
                      return null;
                    },
                  ),

                  SizedBox(height: AppSizes.instance.largePadding),

                  // Government Entity Field (Required)
                  _buildDropdownField(
                    hint: LocaleKeys.government_entity.tr(),
                    value: _selectedGovernmentEntity,
                    items: _governmentEntities,
                    onChanged: (value) =>
                        setState(() => _selectedGovernmentEntity = value),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return LocaleKeys.select_government_entity.tr();
                      }
                      return null;
                    },
                  ),

                  SizedBox(height: AppSizes.instance.largePadding),

                  // Location Field (Optional)
                  CustomTextFormField(
                    hintText: LocaleKeys.location.tr(),
                    controller: _locationController,
                  ),

                  SizedBox(height: AppSizes.instance.largePadding),

                  // Problem Description
                  CustomTextFormField(
                    hintText: LocaleKeys.problem_description.tr(),
                    controller: _descriptionController,
                    maxLines: 5,
                    validationCallback: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return LocaleKeys.enter_problem_description.tr();
                      }
                      return null;
                    },
                  ),

                  SizedBox(height: AppSizes.instance.largePadding),

                  // Image Upload Section
                  Text(
                    LocaleKeys.images.tr(),
                    style: AppStyles.instance.regularText.copyWith(
                      color: context.textSecondary,
                    ),
                  ),

                  SizedBox(height: AppSizes.instance.mediumPadding),

                  // Image Grid
                  _buildImageGrid(),

                  SizedBox(height: AppSizes.instance.largePadding),
                  //
                  // // Attachments Upload Section
                  // Text(
                  //   LocaleKeys.attachments.tr(),
                  //   style: AppStyles.instance.regularText.copyWith(
                  //     color: context.textSecondary,
                  //   ),
                  // ),

                  SizedBox(height: AppSizes.instance.largePadding),

                  // Attachments Grid
                  // _buildAttachmentsGrid(),

                  SizedBox(height: 90),

                  // Action Buttons
                  Row(
                    children: [
                      // Cancel Button
                      Expanded(
                        child: SizedBox(
                          height: 50.h,
                          child: OutlinedButton(
                            onPressed: () => AppNavigator.instance.pop(),
                            style: OutlinedButton.styleFrom(
                              side: BorderSide(color: context.border),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(
                                  AppSizes.instance.mediumRadius,
                                ),
                              ),
                            ),
                            child: Text(
                              LocaleKeys.back.tr(),
                              style: AppStyles.instance.mediumBoldText.copyWith(
                                color: context.textPrimary,
                              ),
                            ),
                          ),
                        ),
                      ),

                      SizedBox(width: AppSizes.instance.mediumPadding),

                      // Submit Button
                      Expanded(
                        child: Consumer<ComplaintProvider>(
                          builder: (context, provider, child) {
                            final isLoading = widget.complaintId == 0
                                ? provider.submitStatus ==
                                      ControllerStatus.loading
                                : provider.updateStatus ==
                                          ControllerStatus.loading ||
                                      provider.getHistoryStatus ==
                                          ControllerStatus.loading;

                            return CustomBottom(
                              text: widget.complaintId == 0
                                  ? LocaleKeys.send_complaint.tr()
                                  : LocaleKeys.update_complaint.tr(),
                              isLoading: isLoading,
                              onPressed: () async {
                                if (_formKey.currentState!.validate()) {
                                  if (widget.complaintId == 0) {
                                    // Create new complaint
                                    await provider.submitComplaint(
                                      description: _descriptionController.text
                                          .trim(),
                                      governorate: _selectedGovernorate!,
                                      governmentEntity:
                                          _selectedGovernmentEntity!,
                                      location:
                                          _locationController.text
                                              .trim()
                                              .isEmpty
                                          ? null
                                          : _locationController.text.trim(),
                                      images: _selectedImages.isEmpty
                                          ? null
                                          : _selectedImages,
                                      attachments: _selectedAttachments.isEmpty
                                          ? null
                                          : _selectedAttachments,
                                    );
                                  } else {
                                    await provider.updateComplaint(
                                      complaintId: widget.complaintId!,
                                      description:
                                          _descriptionController.text
                                              .trim()
                                              .isEmpty
                                          ? null
                                          : _descriptionController.text.trim(),
                                      images: _selectedImages.isEmpty
                                          ? null
                                          : _selectedImages,
                                      attachments: _selectedAttachments.isEmpty
                                          ? null
                                          : _selectedAttachments,
                                    );
                                  }
                                  provider.fetchAllComplaints();
                                }
                              },
                            );
                          },
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: AppSizes.instance.extraLargeMargin),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildDropdownField({
    required String hint,
    required String? value,
    required List<String> items,
    required void Function(String?) onChanged,
    String? Function(String?)? validator,
  }) {
    return Builder(
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            height: 56.h,
            width: 330.w,
            decoration: BoxDecoration(
              // color: context.inputBackground,
              borderRadius: BorderRadius.circular(
                AppSizes.instance.mediumRadius,
              ),
              // border: Border.all(
              //   color: context.primary.withOpacity(0.21),
              //   width: AppSizes.instance.thinBorder,
              // ),
            ),
            child: DropdownButtonFormField<String>(
              value: value,
              decoration: InputDecoration(
                hintText: hint,
                hintStyle: AppStyles.instance.regularText.copyWith(
                  color: context.inputHint,
                ),
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(
                  horizontal: AppSizes.instance.mediumPadding,
                  vertical: AppSizes.instance.mediumPadding,
                ),
                suffixIcon: Icon(
                  Icons.arrow_drop_down,
                  color: context.textSecondary,
                ),
              ),
              items: items.map((String item) {
                return DropdownMenuItem<String>(
                  value: item,
                  child: Text(
                    item,
                    style: AppStyles.instance.regularText.copyWith(
                      color: context.textPrimary,
                    ),
                    textAlign: TextAlign.right,
                  ),
                );
              }).toList(),
              onChanged: onChanged,
              validator: validator,
              style: AppStyles.instance.regularText.copyWith(
                color: context.textPrimary,
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildImageGrid() {
    return Builder(
      builder: (context) {
        return Wrap(
          spacing: 8.w,
          runSpacing: 8.h,
          children: [
            // Add Image Button
            GestureDetector(
              onTap: _pickImages,
              child: Container(
                width: 100.w,
                height: 100.h,
                decoration: BoxDecoration(
                  color: context.inputBackground,
                  borderRadius: BorderRadius.circular(
                    AppSizes.instance.mediumRadius,
                  ),
                  border: Border.all(
                    color: context.primary.withOpacity(0.21),
                    width: AppSizes.instance.thinBorder,
                    style: BorderStyle.solid,
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.add, color: context.primary, size: 32),
                    SizedBox(height: 4.h),
                    Text(
                      LocaleKeys.add_image.tr(),
                      style: AppStyles.instance.smallText.copyWith(
                        color: context.primary,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Selected Images
            ..._selectedImages.asMap().entries.map((entry) {
              final index = entry.key;
              final image = entry.value;
              return Stack(
                children: [
                  Container(
                    width: 100.w,
                    height: 100.h,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(
                        AppSizes.instance.mediumRadius,
                      ),
                      image: DecorationImage(
                        image: FileImage(image),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Positioned(
                    top: 4,
                    left: 4,
                    child: GestureDetector(
                      onTap: () => _removeImage(index),
                      child: Container(
                        padding: EdgeInsets.all(4.w),
                        decoration: BoxDecoration(
                          color: context.error,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.close,
                          color: context.white,
                          size: 16,
                        ),
                      ),
                    ),
                  ),
                ],
              );
            }),
          ],
        );
      },
    );
  }

  // Widget _buildAttachmentsGrid() {
  //   return Builder(
  //     builder: (context) {
  //       return Wrap(
  //         spacing: 8.w,
  //         runSpacing: 8.h,
  //         children: [
  //           // Add Attachment Button
  //           GestureDetector(
  //             onTap: _pickAttachments,
  //             child: Container(
  //               width: 100.w,
  //               height: 100.h,
  //               decoration: BoxDecoration(
  //                 color: context.inputBackground,
  //                 borderRadius: BorderRadius.circular(
  //                   AppSizes.instance.mediumRadius,
  //                 ),
  //                 border: Border.all(
  //                   color: context.primary.withOpacity(0.21),
  //                   width: AppSizes.instance.thinBorder,
  //                   style: BorderStyle.solid,
  //                 ),
  //               ),
  //               child: Column(
  //                 mainAxisAlignment: MainAxisAlignment.center,
  //                 children: [
  //                   Icon(Icons.attach_file, color: context.primary, size: 32),
  //                   SizedBox(height: 4.h),
  //                   Text(
  //                     'إضافة ملف',
  //                     style: AppStyles.instance.smallText.copyWith(
  //                       color: context.primary,
  //                     ),
  //                   ),
  //                 ],
  //               ),
  //             ),
  //           ),
  //
  //           // Selected Attachments
  //           ..._selectedAttachments.asMap().entries.map((entry) {
  //             final index = entry.key;
  //             final attachment = entry.value;
  //             final fileName = attachment.path.split('/').last;
  //
  //             return Stack(
  //               children: [
  //                 Container(
  //                   width: 100.w,
  //                   height: 100.h,
  //                   decoration: BoxDecoration(
  //                     color: context.inputBackground,
  //                     borderRadius: BorderRadius.circular(
  //                       AppSizes.instance.mediumRadius,
  //                     ),
  //                     border: Border.all(
  //                       color: context.primary.withOpacity(0.21),
  //                       width: AppSizes.instance.thinBorder,
  //                     ),
  //                   ),
  //                   child: Column(
  //                     mainAxisAlignment: MainAxisAlignment.center,
  //                     children: [
  //                       Icon(
  //                         Icons.insert_drive_file,
  //                         color: context.primary,
  //                         size: 32,
  //                       ),
  //                       SizedBox(height: 4.h),
  //                       Text(
  //                         fileName.length > 10
  //                             ? '${fileName.substring(0, 10)}...'
  //                             : fileName,
  //                         style: AppStyles.instance.smallText.copyWith(
  //                           color: context.textPrimary,
  //                         ),
  //                         textAlign: TextAlign.center,
  //                         maxLines: 2,
  //                       ),
  //                     ],
  //                   ),
  //                 ),
  //                 Positioned(
  //                   top: 4,
  //                   left: 4,
  //                   child: GestureDetector(
  //                     onTap: () => _removeAttachment(index),
  //                     child: Container(
  //                       padding: EdgeInsets.all(4.w),
  //                       decoration: BoxDecoration(
  //                         color: context.error,
  //                         shape: BoxShape.circle,
  //                       ),
  //                       child: Icon(
  //                         Icons.close,
  //                         color: context.white,
  //                         size: 16,
  //                       ),
  //                     ),
  //                   ),
  //                 ),
  //               ],
  //             );
  //           }),
  //         ],
  //       );
  //     },
  //   );
  // }
}
