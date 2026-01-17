import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:people_voice/features/complaint/data/model/complaint_model.dart';
import 'package:people_voice/features/complaint/data/model/complaint_with_history_model.dart';
import 'package:people_voice/features/complaint/data/model/complaints_list_response_model.dart';

abstract class BaseComplaintRepository {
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
