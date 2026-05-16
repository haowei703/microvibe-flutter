/// 直播状态枚举
enum LiveStatus {
  /// 等待中
  waiting,

  /// 直播中
  live,

  /// 已暂停
  paused,

  /// 已结束
  ended,

  /// 已封禁
  banned;

  /// 从字符串转换
  static LiveStatus fromString(String status) {
    return LiveStatus.values.firstWhere(
      (e) => e.name == status,
      orElse: () => LiveStatus.waiting,
    );
  }

  /// 转换为字符串
  String toServerString() => name;

  /// 是否为直播中
  bool get isLive => this == LiveStatus.live;

  /// 是否可以观看
  bool get isWatchable => this == LiveStatus.live;

  /// 是否已结束
  bool get isEnded => this == LiveStatus.ended || this == LiveStatus.banned;

  /// 获取状态显示文本
  String get displayText {
    switch (this) {
      case LiveStatus.waiting:
        return '等待中';
      case LiveStatus.live:
        return '直播中';
      case LiveStatus.paused:
        return '已暂停';
      case LiveStatus.ended:
        return '已结束';
      case LiveStatus.banned:
        return '已封禁';
    }
  }
}
