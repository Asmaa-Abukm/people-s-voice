import 'package:equatable/equatable.dart';
import 'package:people_voice/features/complaint/data/model/complaint_model.dart';

class ComplaintResponseModel extends Equatable {
  final String message;
  final ComplaintModel complaint;

  const ComplaintResponseModel({
    required this.message,
    required this.complaint,
  });

  factory ComplaintResponseModel.fromJson(Map<String, dynamic> json) {
    return ComplaintResponseModel(
      message: json['message'] as String? ?? '',
      complaint: ComplaintModel.fromJson(json['complaint'] as Map<String, dynamic>),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'message': message,
      'complaint': complaint.toJson(),
    };
  }

  @override
  List<Object?> get props => [message, complaint];
}
