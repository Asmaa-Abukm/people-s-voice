import 'package:equatable/equatable.dart';

class ComplaintModel extends Equatable {
  final int? id;
  final String description;
  final String governorate;
  final String governmentEntity;
  final String? location;
  final String? status;
  final int? citizenId;
  final List<String>? images;
  final List<String>? attachments;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const ComplaintModel({
    this.id,
    required this.description,
    required this.governorate,
    required this.governmentEntity,
    this.location,
    this.status,
    this.citizenId,
    this.images,
    this.attachments,
    this.createdAt,
    this.updatedAt,
  });

  factory ComplaintModel.fromJson(Map<String, dynamic> json) {
    return ComplaintModel(
      id: json['id'] as int?,
      description: json['description'] as String? ?? '',
      governorate: json['governorate'] as String? ?? '',
      governmentEntity: json['government_entity'] as String? ?? '',
      location: json['location'] as String?,
      status: json['status'] as String?,
      citizenId: json['citizen_id'] as int?,
      images: json['images'] != null
          ? List<String>.from(json['images'] as List)
          : null,
      attachments: json['attachments'] != null
          ? List<String>.from(json['attachments'] as List)
          : null,
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'] as String)
          : null,
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'] as String)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'description': description,
      'governorate': governorate,
      'government_entity': governmentEntity,
      'location': location,
      'status': status,
      'citizen_id': citizenId,
      'images': images,
      'attachments': attachments,
      'createdAt': createdAt?.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
    };
  }

  @override
  List<Object?> get props => [
        id,
        description,
        governorate,
        governmentEntity,
        location,
        status,
        citizenId,
        images,
        attachments,
        createdAt,
        updatedAt,
      ];
}

