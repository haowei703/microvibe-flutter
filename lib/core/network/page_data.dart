import 'package:freezed_annotation/freezed_annotation.dart';

part 'page_data.freezed.dart';
part 'page_data.g.dart';

/// 分页数据模型
@Freezed(genericArgumentFactories: true)
sealed class PageData<T> with _$PageData<T> {
  const factory PageData({
    /// 数据列表
    required List<T> list,

    /// 总数
    required int total,

    /// 当前页
    required int page,

    /// 每页数量
    @JsonKey(name: 'page_size') required int pageSize,
  }) = _PageData<T>;

  const PageData._();

  /// 是否还有更多数据
  bool get hasMore => list.length >= pageSize && (page * pageSize) < total;

  /// JSON 序列化工厂方法
  factory PageData.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json) fromJsonT,
  ) => _$PageDataFromJson(json, fromJsonT);
}
