import 'package:dartz/dartz.dart';
import 'package:people_voice/features/complaint/data/model/complaint_with_history_model.dart';
import 'package:people_voice/features/complaint/domain/repository/base_complaint_repository.dart';

class GetComplaintHistoryUseCase {
  final BaseComplaintRepository baseComplaintRepository;

  GetComplaintHistoryUseCase(this.baseComplaintRepository);

  Future<Either<String?, ComplaintWithHistoryModel>> execute({
    required int complaintId,
  }) async {
    return await baseComplaintRepository.getComplaintHistory(
      complaintId: complaintId,
    );
  }
}
