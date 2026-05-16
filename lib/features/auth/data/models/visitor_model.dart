import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:microvibe/features/auth/domain/entities/visitor_entity.dart';

part 'visitor_model.freezed.dart';
part 'visitor_model.g.dart';

@freezed
sealed class VisitorModel with _$VisitorModel {
  const VisitorModel._();

  const factory VisitorModel({
    required int id,
    @Default('') String nickname,
    String? avatar,
    @JsonKey(name: 'visit_time') String? visitTime,
    @JsonKey(name: 'is_followed') @Default(false) bool isFollowed,
  }) = _VisitorModel;

  factory VisitorModel.fromJson(Map<String, dynamic> json) =>
      _$VisitorModelFromJson(json);

  VisitorEntity toEntity() {
    return VisitorEntity(
      id: id,
      nickname: nickname,
      avatar: avatar,
      visitTime: visitTime != null ? DateTime.tryParse(visitTime!) : null,
      isFollowed: isFollowed,
    );
  }
}
