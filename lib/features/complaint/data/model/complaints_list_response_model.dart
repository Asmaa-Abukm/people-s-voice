import 'package:equatable/equatable.dart';
import 'package:people_voice/features/complaint/data/model/complaint_model.dart';

class PaginationModel extends Equatable {
  final int total;
  final int page;
  final int pageSize;
  final int totalPages;

  const PaginationModel({
    required this.total,
    required this.page,
    required this.pageSize,
    required this.totalPages,
  });

  factory PaginationModel.fromJson(Map<String, dynamic> json) {
    return PaginationModel(
      total: json['total'] as int? ?? 0,
      page: json['page'] as int? ?? 1,
      pageSize: json['pageSize'] as int? ?? 10,
      totalPages: json['totalPages'] as int? ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'total': total,
      'page': page,
      'pageSize': pageSize,
      'totalPages': totalPages,
    };
  }

  bool get hasNextPage => page < totalPages;

  @override
  List<Object?> get props => [total, page, pageSize, totalPages];
}

class ComplaintsListResponseModel extends Equatable {
  final String message;
  final List<ComplaintModel> complaints;
  final PaginationModel? pagination;

  const ComplaintsListResponseModel({
    required this.message,
    required this.complaints,
    this.pagination,
  });

  factory ComplaintsListResponseModel.fromJson(Map<String, dynamic> json) {
    final complaintsData = json['complaints'];
    
    List<ComplaintModel> complaintsList = [];
    PaginationModel? paginationModel;

    if (complaintsData != null && complaintsData is Map<String, dynamic>) {
      // Extract data array
      if (complaintsData['data'] != null && complaintsData['data'] is List) {
        complaintsList = (complaintsData['data'] as List)
            .map(
              (complaint) => ComplaintModel.fromJson(
                complaint as Map<String, dynamic>,
              ),
            )
            .toList();
      }

      // Extract pagination info
      if (complaintsData['pagination'] != null) {
        paginationModel = PaginationModel.fromJson(
          complaintsData['pagination'] as Map<String, dynamic>,
        );
      }
    }

    return ComplaintsListResponseModel(
      message: json['message'] as String? ?? '',
      complaints: complaintsList,
      pagination: paginationModel,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'message': message,
      'complaints': {
        'data': complaints.map((complaint) => complaint.toJson()).toList(),
        'pagination': pagination?.toJson(),
      },
    };
  }

  @override
  List<Object?> get props => [message, complaints, pagination];
}
