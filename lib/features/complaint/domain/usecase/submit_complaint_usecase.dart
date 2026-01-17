import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:people_voice/features/complaint/data/model/complaint_model.dart';
import 'package:people_voice/features/complaint/domain/repository/base_complaint_repository.dart';

class SubmitComplaintUseCase {
  final BaseComplaintRepository baseComplaintRepository;

  SubmitComplaintUseCase(this.baseComplaintRepository);

  Future<Either<String?, ComplaintModel>> execute({
    required String description,
    required String governorate,
    required String governmentEntity,
    String? location,
    List<File>? images,
    List<File>? attachments,
  }) async {
    return await baseComplaintRepository.submitComplaint(
      description: description,
      governorate: governorate,
      governmentEntity: governmentEntity,
      location: location,
      images: images,
      attachments: attachments,
    );
  }
}

