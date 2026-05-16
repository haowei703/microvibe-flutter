import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:microvibe/app/router/route_paths.dart';
import 'package:microvibe/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:microvibe/core/utils/toast_utils.dart';

class AuthCallbackPage extends StatefulWidget {
  final String? token;
  final String? userId;

  const AuthCallbackPage({super.key, this.token, this.userId});

  @override
  State<AuthCallbackPage> createState() => _AuthCallbackPageState();
}

class _AuthCallbackPageState extends State<AuthCallbackPage> {
  @override
  void initState() {
    super.initState();
    _processAuth();
  }

  void _processAuth() {
    final token = widget.token;
    final userId = widget.userId;

    if (token != null && token.isNotEmpty) {
      context.read<AuthBloc>().add(
        AuthEvent.oauthDeepLinkReceived(token: token, userId: userId),
      );
    } else {
      ToastUtils.error('登录失败：未获取到有效的 Token');
      context.go(RoutePaths.login.path);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        state.maybeWhen(
          authenticated: (_) {
            ToastUtils.success('登录成功');
            context.go(RoutePaths.recommended.path);
          },
          unauthenticated: (message) {
            if (message != null) {
              ToastUtils.error('登录失败: $message');
            }
            context.go(RoutePaths.login.path);
          },
          orElse: () {},
        );
      },
      child: const Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircularProgressIndicator(),
              SizedBox(height: 24),
              Text('正在完成登录，请稍候...', style: TextStyle(fontSize: 16)),
            ],
          ),
        ),
      ),
    );
  }
}
