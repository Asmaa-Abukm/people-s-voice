import 'package:dartz/dartz.dart';
import 'package:people_voice/features/complaint/domain/repository/base_complaint_repository.dart';

class DeleteComplaintUseCase {
  final BaseComplaintRepository baseComplaintRepository;

  DeleteComplaintUseCase(this.baseComplaintRepository);

  Future<Either<String?, bool>> execute({required int complaintId}) async {
    return await baseComplaintRepository.deleteComplaint(
      complaintId: complaintId,
    );
  }
}
