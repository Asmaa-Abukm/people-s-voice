import 'package:dartz/dartz.dart';
import 'package:people_voice/features/complaint/data/model/complaints_list_response_model.dart';
import 'package:people_voice/features/complaint/domain/repository/base_complaint_repository.dart';

class GetAllComplaintsUseCase {
  final BaseComplaintRepository baseComplaintRepository;

  GetAllComplaintsUseCase(this.baseComplaintRepository);

  Future<Either<String?, ComplaintsListResponseModel>> execute({
    int page = 1,
    int pageSize = 10,
  }) async {
    return await baseComplaintRepository.getAllComplaints(
      page: page,
      pageSize: pageSize,
    );
  }
}
