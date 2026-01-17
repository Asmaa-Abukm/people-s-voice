import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:people_voice/features/complaint/data/data_source/complaint_data_source.dart';
import 'package:people_voice/features/complaint/data/model/complaint_model.dart';
import 'package:people_voice/features/complaint/data/model/complaint_with_history_model.dart';
import 'package:people_voice/features/complaint/data/model/complaints_list_response_model.dart';
import 'package:people_voice/features/complaint/domain/repository/base_complaint_repository.dart';

class ComplaintRepository implements BaseComplaintRepository {
  final BaseComplaintRemoteDataSource baseComplaintRemoteDataSource;

  ComplaintRepository(this.baseComplaintRemoteDataSource);

  @override
  Future<Either<String?, ComplaintModel>> submitComplaint({
    required String description,
    required String governorate,
    required String governmentEntity,
    String? location,
    List<File>? images,
    List<File>? attachments,
  }) async {
    return await baseComplaintRemoteDataSource.submitComplaint(
      description: description,
      governorate: governorate,
      governmentEntity: governmentEntity,
      location: location,
      images: images,
      attachments: attachments,
    );
  }

  @override
  Future<Either<String?, ComplaintsListResponseModel>> getAllComplaints({
    int page = 1,
    int pageSize = 10,
  }) async {
    return await baseComplaintRemoteDataSource.getAllComplaints(
      page: page,
      pageSize: pageSize,
    );
  }

  @override
  Future<Either<String?, ComplaintModel>> updateComplaint({
    required int complaintId,
    String? description,
    List<File>? images,
    List<File>? attachments,
  }) async {
    return await baseComplaintRemoteDataSource.updateComplaint(
      complaintId: complaintId,
      description: description,
      images: images,
      attachments: attachments,
    );
  }

  @override
  Future<Either<String?, bool>> deleteComplaint({
    required int complaintId,
  }) async {
    return await baseComplaintRemoteDataSource.deleteComplaint(
      complaintId: complaintId,
    );
  }

  @override
  Future<Either<String?, ComplaintWithHistoryModel>> getComplaintHistory({
    required int complaintId,
  }) async {
    return await baseComplaintRemoteDataSource.getComplaintHistory(
      complaintId: complaintId,
    );
  }
}
