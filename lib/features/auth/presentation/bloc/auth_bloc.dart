import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:microvibe/core/usecases/usecase.dart';
import 'package:microvibe/features/auth/domain/entities/user_entity.dart';
import 'package:microvibe/features/auth/domain/usecases/get_cached_user_usecase.dart';
import 'package:microvibe/features/auth/domain/usecases/get_current_user_usecase.dart';
import 'package:microvibe/features/auth/domain/usecases/login_usecase.dart';
import 'package:microvibe/features/auth/domain/usecases/logout_usecase.dart';
import 'package:microvibe/features/auth/domain/usecases/oauth_login_usecase.dart';
import 'package:microvibe/features/auth/domain/usecases/register_usecase.dart';
import 'package:microvibe/features/message/domain/usecases/connect_socket.dart';
import 'package:microvibe/features/message/domain/usecases/disconnect_socket.dart';

part 'auth_event.dart';
part 'auth_state.dart';
part 'auth_bloc.freezed.dart';

@lazySingleton
class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final GetCachedUserUseCase _getCachedUserUseCase;
  final GetCurrentUserUseCase _getCurrentUserUseCase;
  final LoginUseCase _loginUseCase;
  final RegisterUseCase _registerUseCase;
  final LogoutUseCase _logoutUseCase;
  final OAuthLoginUseCase _oauthLoginUseCase;
  final ConnectSocketUseCase _connectSocketUseCase;
  final DisconnectSocketUseCase _disconnectSocketUseCase;

  AuthBloc(
    this._getCachedUserUseCase,
    this._getCurrentUserUseCase,
    this._loginUseCase,
    this._registerUseCase,
    this._logoutUseCase,
    this._oauthLoginUseCase,
    this._connectSocketUseCase,
    this._disconnectSocketUseCase,
  ) : super(const AuthState.initial()) {
    on<_AppStarted>(_onAppStarted);
    on<_LoginRequested>(_onLoginRequested);
    on<_RegisterRequested>(_onRegisterRequested);
    on<_LogoutRequested>(_onLogoutRequested);
    on<_OAuthDeepLinkReceived>(_onOAuthDeepLinkReceived);
    on<_UserChanged>(_onUserChanged);
  }

  void _onUserChanged(_UserChanged event, Emitter<AuthState> emit) {
    emit(AuthState.authenticated(event.user));
  }

  Future<void> _onAppStarted(_AppStarted event, Emitter<AuthState> emit) async {
    // 发射 loading 状态，防止 UI 闪烁
    emit(const AuthState.loading());

    // 1. 获取缓存的用户信息，如果存在则立即发射已认证状态 (Stale Data)
    final cacheResult = await _getCachedUserUseCase(NoParams()).run();
    bool hasCachedUser = false;
    cacheResult.fold(
      (_) {}, // 忽略缓存错误
      (optionUser) {
        optionUser.fold(
          () {}, // 无缓存
          (user) {
            hasCachedUser = true;
            emit(AuthState.authenticated(user));
            _connectSocketUseCase();
          },
        );
      },
    );

    // 2. 只有本地有缓存时才发起远程请求验证 token (Revalidate)
    if (hasCachedUser) {
      final remoteResult = await _getCurrentUserUseCase(NoParams()).run();
      remoteResult.fold(
        (failure) {
          // Token 失效，退出登录
          emit(const AuthState.unauthenticated());
          _disconnectSocketUseCase();
        },
        (user) {
          // 更新为最新的用户信息
          emit(AuthState.authenticated(user));
          _connectSocketUseCase();
        },
      );
    } else {
      // 本地无缓存用户，但可能仍有有效 token，检查并尝试恢复
      final isAuth = await _getCachedUserUseCase.repository.isAuthenticated().run();
      if (isAuth) {
        final remoteResult = await _getCurrentUserUseCase(NoParams()).run();
        remoteResult.fold(
          (failure) {
            emit(const AuthState.unauthenticated());
            _disconnectSocketUseCase();
          },
          (user) {
            emit(AuthState.authenticated(user));
            _connectSocketUseCase();
          },
        );
      } else {
        emit(const AuthState.unauthenticated());
        _disconnectSocketUseCase();
      }
    }
  }

  Future<void> _onLoginRequested(
    _LoginRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthState.loading());
    final result = await _loginUseCase(
      LoginParams(username: event.username, password: event.password),
    ).run();
    result.fold(
      (failure) {
        emit(AuthState.unauthenticated(message: failure.message));
        _disconnectSocketUseCase();
      },
      (user) {
        emit(AuthState.authenticated(user));
        _connectSocketUseCase();
      },
    );
  }

  Future<void> _onRegisterRequested(
    _RegisterRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthState.loading());
    final result = await _registerUseCase(
      RegisterParams(
        username: event.username,
        email: event.email,
        password: event.password,
        nickname: event.nickname,
      ),
    ).run();
    result.fold(
      (failure) {
        emit(AuthState.unauthenticated(message: failure.message));
        _disconnectSocketUseCase();
      },
      (user) {
        emit(AuthState.authenticated(user));
        _connectSocketUseCase();
      },
    );
  }

  Future<void> _onLogoutRequested(
    _LogoutRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthState.loading());
    await _logoutUseCase(NoParams()).run();
    emit(const AuthState.unauthenticated());
    _disconnectSocketUseCase();
  }

  Future<void> _onOAuthDeepLinkReceived(
    _OAuthDeepLinkReceived event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthState.loading());
    final result = await _oauthLoginUseCase(
      OAuthLoginParams(token: event.token, userId: event.userId),
    ).run();
    result.fold(
      (failure) {
        emit(AuthState.unauthenticated(message: failure.message));
        _disconnectSocketUseCase();
      },
      (user) {
        emit(AuthState.authenticated(user));
        _connectSocketUseCase();
      },
    );
  }
}
