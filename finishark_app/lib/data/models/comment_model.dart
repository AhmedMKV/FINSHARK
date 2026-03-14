import 'package:json_annotation/json_annotation.dart';

part 'comment_model.g.dart';

@JsonSerializable()
class CommentModel {
  final int id;
  final String title;
  final String content;
  final String createdBy;
  final DateTime createdAt;
  final int? stockId;

  CommentModel({
    required this.id,
    required this.title,
    required this.content,
    required this.createdBy,
    required this.createdAt,
    this.stockId,
  });

  factory CommentModel.fromJson(Map<String, dynamic> json) =>
      _$CommentModelFromJson(json);

  Map<String, dynamic> toJson() => _$CommentModelToJson(this);

  CommentModel copyWith({
    int? id,
    String? title,
    String? content,
    String? createdBy,
    DateTime? createdAt,
    int? stockId,
  }) {
    return CommentModel(
      id: id ?? this.id,
      title: title ?? this.title,
      content: content ?? this.content,
      createdBy: createdBy ?? this.createdBy,
      createdAt: createdAt ?? this.createdAt,
      stockId: stockId ?? this.stockId,
    );
  }
}

@JsonSerializable()
class CreateCommentRequest {
  final String title;
  final String content;

  CreateCommentRequest({
    required this.title,
    required this.content,
  });

  factory CreateCommentRequest.fromJson(Map<String, dynamic> json) =>
      _$CreateCommentRequestFromJson(json);

  Map<String, dynamic> toJson() => _$CreateCommentRequestToJson(this);
}

@JsonSerializable()
class UpdateCommentRequest {
  final String title;
  final String content;

  UpdateCommentRequest({
    required this.title,
    required this.content,
  });

  factory UpdateCommentRequest.fromJson(Map<String, dynamic> json) =>
      _$UpdateCommentRequestFromJson(json);

  Map<String, dynamic> toJson() => _$UpdateCommentRequestToJson(this);
}