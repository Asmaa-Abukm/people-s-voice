import 'package:flutter/material.dart';
import 'package:people_voice/core/enums/controller_status.dart';
import 'package:people_voice/core/resource/sizes/app_sizes.dart';
import 'package:people_voice/core/resource/sizes/app_styles.dart';
import 'package:people_voice/core/theme/theme.dart';
import 'package:people_voice/core/widgets/custom_app_bar.dart';
import 'package:people_voice/core/locale/language_provider.dart';
import 'package:people_voice/features/complaint/data/model/complaint_model.dart';
import 'package:people_voice/features/complaint/presentation/provider/complaint_provider.dart';
import 'package:people_voice/features/complaint/presentation/view/widgets/complaint_card_widget.dart';
import 'package:people_voice/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:provider/provider.dart';

class MyComplaintsPage extends StatefulWidget {
  const MyComplaintsPage({super.key});

  @override
  State<MyComplaintsPage> createState() => _MyComplaintsPageState();
}

class _MyComplaintsPageState extends State<MyComplaintsPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _scrollController.addListener(_onScroll);
    
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = Provider.of<ComplaintProvider>(context, listen: false);
      provider.fetchAllComplaints(isRefresh: true);
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent * 0.8) {
      final provider = Provider.of<ComplaintProvider>(context, listen: false);
      if (provider.hasNextPage && !provider.isLoadingMore) {
        provider.fetchMoreComplaints();
      }
    }
  }

  List<ComplaintModel> _getActiveComplaints(List<ComplaintModel> complaints) {
    return complaints.where((complaint) {
      final status = complaint.status?.toLowerCase().trim();
      return status == 'جديدة' ||
          status == 'قيد المعالجة' ||
          status == 'بانتظار معلومات اضافية';
    }).toList();
  }

  List<ComplaintModel> _getCompletedComplaints(List<ComplaintModel> complaints) {
    return complaints.where((complaint) {
      final status = complaint.status?.toLowerCase().trim();
      return status == 'منجزة';
    }).toList();
  }

  List<ComplaintModel> _getCancelledComplaints(List<ComplaintModel> complaints) {
    return complaints.where((complaint) {
      final status = complaint.status?.toLowerCase().trim();
      return status == 'مرفوضة';
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<LanguageProvider>(
      builder: (context, languageProvider, child) {
        return Consumer<ThemeNotifier>(
          builder: (context, themeNotifier, child) {
            return Scaffold(
              backgroundColor: context.background,
              appBar: CustomAppBar(
                title: LocaleKeys.my_complaints.tr(),
                bottom: TabBar(
                  controller: _tabController,
                  indicatorColor: context.primary,
                  labelColor: context.primary,
                  unselectedLabelColor: context.textSecondary,
                  labelStyle: AppStyles.instance.mediumBoldText,
                  unselectedLabelStyle: AppStyles.instance.regularText,
                  tabs: [
                    Tab(text: LocaleKeys.active_complaints.tr()),
                    Tab(text: LocaleKeys.completed_complaints.tr()),
                    Tab(text: LocaleKeys.cancelled_complaints.tr()),
                  ],
                ),
              ),
              body: Consumer<ComplaintProvider>(
                builder: (context, provider, child) {
                  if (provider.getAllStatus == ControllerStatus.loading &&
                      provider.complaints.isEmpty) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (provider.getAllStatus == ControllerStatus.error &&
                      provider.complaints.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            provider.getAllError!.message,
                            style: AppStyles.instance.regularText.copyWith(
                              color: context.error,
                            ),
                          ),
                          SizedBox(height: AppSizes.instance.mediumPadding),
                          ElevatedButton(
                            onPressed: () {
                              provider.fetchAllComplaints(isRefresh: true);
                            },
                            child: Text(LocaleKeys.try_again.tr()),
                          ),
                        ],
                      ),
                    );
                  }

                  return TabBarView(
                    controller: _tabController,
                    children: [
                      _buildTabContent(
                        context,
                        _getActiveComplaints(provider.complaints),
                        LocaleKeys.no_active_complaints.tr(),
                        provider,
                      ),
                      _buildTabContent(
                        context,
                        _getCompletedComplaints(provider.complaints),
                        LocaleKeys.no_completed_complaints.tr(),
                        provider,
                      ),
                      _buildTabContent(
                        context,
                        _getCancelledComplaints(provider.complaints),
                        LocaleKeys.no_cancelled_complaints.tr(),
                        provider,
                      ),
                    ],
                  );
                },
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildTabContent(
    BuildContext context,
    List<ComplaintModel> complaints,
    String emptyMessage,
    ComplaintProvider provider,
  ) {
    if (complaints.isEmpty && provider.getAllStatus == ControllerStatus.loaded) {
      return Center(
        child: Padding(
          padding: EdgeInsets.all(AppSizes.instance.extraLargeMargin),
          child: Text(
            emptyMessage,
            style: AppStyles.instance.regularText.copyWith(
              color: context.textSecondary,
            ),
          ),
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: () async {
        await provider.fetchAllComplaints(isRefresh: true);
      },
      child: ListView.builder(
        controller: _scrollController,
        padding: EdgeInsets.symmetric(
          horizontal: AppSizes.instance.largePadding,
        ),
        itemCount: complaints.length + (provider.isLoadingMore ? 1 : 0),
        itemBuilder: (context, index) {
          if (index == complaints.length && provider.isLoadingMore) {
            return Padding(
              padding: EdgeInsets.all(AppSizes.instance.largePadding),
              child: const Center(child: CircularProgressIndicator()),
            );
          }

          return ComplaintCardWidget(
            complaint: complaints[index],
            showActions: _tabController.index == 0, // Show actions only in active tab
          );
        },
      ),
    );
  }
}
