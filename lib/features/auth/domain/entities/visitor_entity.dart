import 'package:freezed_annotation/freezed_annotation.dart';

part 'visitor_entity.freezed.dart';

@freezed
sealed class VisitorEntity with _$VisitorEntity {
  const factory VisitorEntity({
    required int id,
    @Default('') String nickname,
    String? avatar,
    DateTime? visitTime,
    @Default(false) bool isFollowed,
  }) = _VisitorEntity;
}
