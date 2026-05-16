/// 路由定义
class RoutePath {
  final String name;
  final String path;
  final bool isNeedLogin;

  const RoutePath({
    required this.name,
    required this.path,
    this.isNeedLogin = false,
  });
}

/// 路由路径常量
class RoutePaths {
  RoutePaths._();

  // 关注
  static const RoutePath following = RoutePath(
    name: 'following',
    path: '/following',
  );
  // 推荐
  static const RoutePath recommended = RoutePath(
    name: 'recommended',
    path: '/recommended',
  );
  // 直播
  static const RoutePath live = RoutePath(name: 'live', path: '/live');
  // 朋友
  static const RoutePath friends = RoutePath(name: 'friends', path: '/friends');
  // 消息
  static const RoutePath messages = RoutePath(
    name: 'messages',
    path: '/messages',
  );
  // 个人中心
  static const RoutePath profile = RoutePath(name: 'profile', path: '/profile');

  // 用户主页
  static const RoutePath userProfile = RoutePath(
    name: 'userProfile',
    path: '/user/:userId',
  );

  // 关注/粉丝列表
  static const RoutePath followList = RoutePath(
    name: 'followList',
    path: '/user/:userId/follow',
  );

  // 编辑资料
  static const RoutePath editProfile = RoutePath(
    name: 'editProfile',
    path: '/profile/edit',
    isNeedLogin: true,
  );

  // 编辑简介
  static const RoutePath editBio = RoutePath(
    name: 'editBio',
    path: '/profile/edit-bio',
    isNeedLogin: true,
  );

  // 选择省份
  static const RoutePath selectProvince = RoutePath(
    name: 'selectProvince',
    path: '/profile/select-province',
    isNeedLogin: true,
  );

  // 选择城市
  static const RoutePath selectCity = RoutePath(
    name: 'selectCity',
    path: '/profile/select-city',
    isNeedLogin: true,
  );

  // 聊天页
  static const RoutePath chat = RoutePath(
    name: 'chat',
    path: '/messages/chat/:conversationId',
  );

  // 互动消息详情页
  static const RoutePath interactions = RoutePath(
    name: 'interactions',
    path: '/messages/interactions',
    isNeedLogin: true,
  );

  // 观看历史
  static const RoutePath history = RoutePath(
    name: 'history',
    path: '/history',
    isNeedLogin: true,
  );

  // 视频上传
  static const RoutePath videoUpload = RoutePath(
    name: 'videoUpload',
    path: '/upload',
    isNeedLogin: true,
  );

  // 设置（隐私设置）
  static const RoutePath settings = RoutePath(
    name: 'settings',
    path: '/settings',
    isNeedLogin: true,
  );

  // 登录
  static const RoutePath login = RoutePath(name: 'login', path: '/login');

  // 注册
  static const RoutePath register = RoutePath(
    name: 'register',
    path: '/register',
  );

  // Web OAuth 回调
  static const RoutePath authCallback = RoutePath(
    name: 'authCallback',
    path: '/auth/callback',
  );

  // 搜索
  static const RoutePath search = RoutePath(name: 'search', path: '/search');

  // 搜索结果
  static const RoutePath searchResults = RoutePath(
    name: 'searchResults',
    path: '/search/results',
  );

  // 视频详情播放页
  static const RoutePath videoDetail = RoutePath(
    name: 'videoDetail',
    path: '/video/detail',
  );

  // 创作者中心
  static const RoutePath creatorCenter = RoutePath(
    name: 'creatorCenter',
    path: '/creator-center',
    isNeedLogin: true,
  );

  // 管理员后台
  static const RoutePath adminDashboard = RoutePath(
    name: 'adminDashboard',
    path: '/admin',
    isNeedLogin: true,
  );
}
