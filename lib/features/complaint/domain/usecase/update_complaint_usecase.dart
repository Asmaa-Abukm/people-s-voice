import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:people_voice/features/complaint/data/model/complaint_model.dart';
import 'package:people_voice/features/complaint/domain/repository/base_complaint_repository.dart';

class UpdateComplaintUseCase {
  final BaseComplaintRepository baseComplaintRepository;

  UpdateComplaintUseCase(this.baseComplaintRepository);

  Future<Either<String?, ComplaintModel>> execute({
    required int complaintId,
    String? description,
    List<File>? images,
    List<File>? attachments,
  }) async {
    return await baseComplaintRepository.updateComplaint(
      complaintId: complaintId,
      description: description,
      images: images,
      attachments: attachments,
    );
  }
}
