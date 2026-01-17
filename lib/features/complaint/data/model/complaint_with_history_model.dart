import 'package:equatable/equatable.dart';
import 'package:people_voice/features/complaint/data/model/complaint_model.dart';

class ComplaintWithHistoryModel extends Equatable {
  final ComplaintModel complaint;
  final List<dynamic>? history;

  const ComplaintWithHistoryModel({
    required this.complaint,
    this.history,
  });

  factory ComplaintWithHistoryModel.fromJson(Map<String, dynamic> json) {
    return ComplaintWithHistoryModel(
      complaint: ComplaintModel.fromJson(
        json['complaint'] as Map<String, dynamic>,
      ),
      history: json['history'] as List<dynamic>?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'complaint': complaint.toJson(),
      'history': history,
    };
  }

  @override
  List<Object?> get props => [complaint, history];
}
