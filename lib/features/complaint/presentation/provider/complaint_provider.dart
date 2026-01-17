import 'dart:io';

import 'package:flutter/material.dart';
import 'package:people_voice/core/error/error_model.dart';
import 'package:people_voice/features/complaint/data/model/complaint_model.dart';
import 'package:people_voice/features/complaint/data/model/complaint_with_history_model.dart';
import 'package:people_voice/features/complaint/domain/usecase/delete_complaint_usecase.dart';
import 'package:people_voice/features/complaint/domain/usecase/get_all_complaints_usecase.dart';
import 'package:people_voice/features/complaint/domain/usecase/get_complaint_history_usecase.dart';
import 'package:people_voice/features/complaint/domain/usecase/submit_complaint_usecase.dart';
import 'package:people_voice/features/complaint/domain/usecase/update_complaint_usecase.dart';

import '../../../../core/enums/controller_status.dart';
import '../../../../core/managers/locator/manager_locator.dart';

class ComplaintProvider with ChangeNotifier {
  ControllerStatus getAllStatus = ControllerStatus.initial;
  ControllerStatus deleteComplaint = ControllerStatus.initial;
  ControllerStatus submitStatus = ControllerStatus.initial;
  ControllerStatus updateStatus = ControllerStatus.initial;
  ControllerStatus getHistoryStatus = ControllerStatus.initial;

  final GetAllComplaintsUseCase getAllComplaintsUseCase =
      GetAllComplaintsUseCase(sl());
  final DeleteComplaintUseCase deleteComplaintUseCase = DeleteComplaintUseCase(
    sl(),
  );
  final SubmitComplaintUseCase submitComplaintUseCase = SubmitComplaintUseCase(
    sl(),
  );
  final UpdateComplaintUseCase updateComplaintUseCase = UpdateComplaintUseCase(
    sl(),
  );
  final GetComplaintHistoryUseCase getComplaintHistoryUseCase =
      GetComplaintHistoryUseCase(sl());

  ErrorModel? getAllError;
  ErrorModel? errorModelDelete;
  ErrorModel? submitError;
  ErrorModel? updateError;
  ErrorModel? getHistoryError;

  List<ComplaintModel> complaints = [];
  ComplaintModel? submittedComplaint;
  ComplaintModel? updatedComplaint;
  ComplaintWithHistoryModel? complaintWithHistory;

  // Pagination
  int _currentPage = 1;
  final int _pageSize = 10;
  bool _hasNextPage = false;
  bool _isLoadingMore = false;

  int get currentPage => _currentPage;
  bool get hasNextPage => _hasNextPage;
  bool get isLoadingMore => _isLoadingMore;

  Future<void> fetchAllComplaints({bool isRefresh = false}) async {
    if (isRefresh) {
      _currentPage = 1;
      getAllStatus = ControllerStatus.loading;
    } else {
      _isLoadingMore = true;
    }
    notifyListeners();

    final result = await getAllComplaintsUseCase.execute(
      page: _currentPage,
      pageSize: _pageSize,
    );

    return result.fold(
      (l) {
        if (isRefresh) {
          getAllStatus = ControllerStatus.error;
          getAllError = ErrorModel(message: l.toString());
        }
        _isLoadingMore = false;
        notifyListeners();
      },
      (r) {
        if (isRefresh) {
          complaints = r.complaints;
          getAllStatus = ControllerStatus.loaded;
        } else {
          complaints.addAll(r.complaints);
        }
        _hasNextPage = r.pagination?.hasNextPage ?? false;
        if (_hasNextPage) {
          _currentPage++;
        }
        _isLoadingMore = false;
        notifyListeners();
      },
    );
  }

  Future<void> fetchMoreComplaints() async {
    if (!_hasNextPage || _isLoadingMore) return;
    await fetchAllComplaints(isRefresh: false);
  }

  Future<void> deleteComplaints(int complaintId) async {
    deleteComplaint = ControllerStatus.loading;
    notifyListeners();

    final result = await deleteComplaintUseCase.execute(
      complaintId: complaintId,
    );

    return result.fold(
      (l) {
        deleteComplaint = ControllerStatus.error;
        errorModelDelete = ErrorModel(message: l.toString());
        notifyListeners();
      },
      (r) {
        deleteComplaint = ControllerStatus.loaded;
        notifyListeners();
        fetchAllComplaints();
      },
    );
  }

  Future<void> submitComplaint({
    required String description,
    required String governorate,
    required String governmentEntity,
    String? location,
    List<File>? images,
    List<File>? attachments,
  }) async {
    submitStatus = ControllerStatus.loading;
    notifyListeners();

    final result = await submitComplaintUseCase.execute(
      description: description,
      governorate: governorate,
      governmentEntity: governmentEntity,
      location: location,
      images: images,
      attachments: attachments,
    );

    return result.fold(
      (l) {
        submitStatus = ControllerStatus.error;
        submitError = ErrorModel(message: l ?? 'حدث خطأ غير معروف');
        notifyListeners();
      },
      (r) {
        submitStatus = ControllerStatus.loaded;
        // submittedComplaint = r;
        notifyListeners();
      },
    );
  }

  Future<void> updateComplaint({
    required int complaintId,
    String? description,
    List<File>? images,
    List<File>? attachments,
  }) async {
    updateStatus = ControllerStatus.loading;
    notifyListeners();

    final result = await updateComplaintUseCase.execute(
      complaintId: complaintId,
      description: description,
      images: images,
      attachments: attachments,
    );

    return result.fold(
      (l) {
        updateStatus = ControllerStatus.error;
        updateError = ErrorModel(message: l ?? 'حدث خطأ غير معروف');
        notifyListeners();
      },
      (r) {
        updateStatus = ControllerStatus.loaded;
        updatedComplaint = r;
        notifyListeners();
      },
    );
  }

  Future<void> getComplaintHistory({required int complaintId}) async {
    getHistoryStatus = ControllerStatus.loading;
    notifyListeners();

    final result = await getComplaintHistoryUseCase.execute(
      complaintId: complaintId,
    );

    return result.fold(
      (l) {
        getHistoryStatus = ControllerStatus.error;
        getHistoryError = ErrorModel(message: l ?? 'حدث خطأ غير معروف');
        notifyListeners();
      },
      (r) {
        getHistoryStatus = ControllerStatus.loaded;
        complaintWithHistory = r;
        notifyListeners();
      },
    );
  }
}
