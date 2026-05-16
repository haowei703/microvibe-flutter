import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:microvibe/app/router/route_paths.dart';
import 'package:microvibe/features/auth/presentation/bloc/auth_bloc.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _usernameController = TextEditingController();
  final _nicknameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _usernameController.dispose();
    _nicknameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthBloc, AuthState>(
      listener: (context, state) {
        state.maybeWhen(
          authenticated: (_) => context.go(RoutePaths.recommended.path),
          unauthenticated: (msg) {
            if (msg != null) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('注册失败: $msg'),
                  backgroundColor: Colors.red,
                ),
              );
            }
          },
          orElse: () {},
        );
      },
      builder: (context, state) {
        final isLoading = state.maybeWhen(
          loading: () => true,
          orElse: () => false,
        );

        return Scaffold(
          backgroundColor: Colors.white,
          body: SafeArea(
            child: Column(
              children: [
                _buildBackButton(context),
                Expanded(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.symmetric(horizontal: 32.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 8.h),
                        Center(
                          child: Icon(
                            Icons.vibration,
                            size: 56.w,
                            color: const Color(0xFFFF0050),
                          ),
                        ),
                        SizedBox(height: 12.h),
                        Center(
                          child: Text(
                            '创建账号',
                            style: TextStyle(
                              color: Colors.black87,
                              fontSize: 28.sp,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        SizedBox(height: 6.h),
                        Center(
                          child: Text(
                            '加入 MicroVibe，分享你的精彩',
                            style: TextStyle(
                              color: Colors.black45,
                              fontSize: 14.sp,
                            ),
                          ),
                        ),
                        SizedBox(height: 32.h),
                        _buildRegisterForm(isLoading),
                        SizedBox(height: 32.h),
                        _buildRegisterButton(isLoading),
                        SizedBox(height: 24.h),
                        _buildFooter(context),
                        SizedBox(height: 32.h),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildBackButton(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 8.h),
        child: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black87),
          onPressed: () {
            if (context.canPop()) {
              context.pop();
            } else {
              context.go(RoutePaths.login.path);
            }
          },
        ),
      ),
    );
  }

  Widget _buildRegisterForm(bool isLoading) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLabel('用户名'),
        SizedBox(height: 8.h),
        _buildField(
          controller: _usernameController,
          hint: '输入用户名',
          icon: Icons.person_outline,
          enabled: !isLoading,
        ),
        SizedBox(height: 16.h),
        _buildLabel('昵称（选填）'),
        SizedBox(height: 8.h),
        _buildField(
          controller: _nicknameController,
          hint: '输入昵称，默认同用户名',
          icon: Icons.badge_outlined,
          enabled: !isLoading,
        ),
        SizedBox(height: 16.h),
        _buildLabel('邮箱'),
        SizedBox(height: 8.h),
        _buildField(
          controller: _emailController,
          hint: '输入邮箱',
          icon: Icons.email_outlined,
          keyboardType: TextInputType.emailAddress,
          enabled: !isLoading,
        ),
        SizedBox(height: 16.h),
        _buildLabel('密码'),
        SizedBox(height: 8.h),
        _buildField(
          controller: _passwordController,
          hint: '输入密码',
          icon: Icons.lock_outline,
          obscureText: _obscurePassword,
          enabled: !isLoading,
          suffixIcon: IconButton(
            icon: Icon(
              _obscurePassword ? Icons.visibility_off : Icons.visibility,
              color: Colors.black38,
            ),
            onPressed: () =>
                setState(() => _obscurePassword = !_obscurePassword),
          ),
        ),
        SizedBox(height: 16.h),
        _buildLabel('确认密码'),
        SizedBox(height: 8.h),
        _buildField(
          controller: _confirmPasswordController,
          hint: '再次输入密码',
          icon: Icons.lock_outline,
          obscureText: _obscurePassword,
          enabled: !isLoading,
        ),
      ],
    );
  }

  Widget _buildLabel(String text) => Text(
    text,
    style: TextStyle(
      color: Colors.black87,
      fontSize: 14.sp,
      fontWeight: FontWeight.w500,
    ),
  );

  Widget _buildField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    bool obscureText = false,
    bool enabled = true,
    TextInputType? keyboardType,
    Widget? suffixIcon,
  }) => TextField(
    controller: controller,
    obscureText: obscureText,
    enabled: enabled,
    keyboardType: keyboardType,
    autocorrect: false,
    style: const TextStyle(color: Colors.black87),
    decoration: InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: Colors.black38),
      filled: true,
      fillColor: const Color(0xFFF5F5F5),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.r),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.r),
        borderSide: const BorderSide(color: Color(0xFFE0E0E0), width: 1),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.r),
        borderSide: const BorderSide(color: Color(0xFFFF0050), width: 1.5),
      ),
      prefixIcon: Icon(icon, color: Colors.black38),
      suffixIcon: suffixIcon,
    ),
  );

  Widget _buildRegisterButton(bool isLoading) {
    return SizedBox(
      width: double.infinity,
      height: 52.h,
      child: ElevatedButton(
        onPressed: isLoading ? null : _onRegisterPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFFF0050),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.r),
          ),
          disabledBackgroundColor: const Color(
            0xFFFF0050,
          ).withValues(alpha: 0.5),
        ),
        child: isLoading
            ? const SizedBox(
                width: 22,
                height: 22,
                child: CircularProgressIndicator(
                  color: Colors.white,
                  strokeWidth: 2.5,
                ),
              )
            : const Text(
                '立即注册',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2,
                ),
              ),
      ),
    );
  }

  Widget _buildFooter(BuildContext context) {
    return Center(
      child: GestureDetector(
        onTap: () {
          if (context.canPop()) {
            context.pop();
          } else {
            context.go(RoutePaths.login.path);
          }
        },
        child: RichText(
          text: TextSpan(
            text: '已有账号？ ',
            style: TextStyle(color: Colors.black54, fontSize: 14.sp),
            children: const [
              TextSpan(
                text: '立即登录',
                style: TextStyle(
                  color: Color(0xFFFF0050),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _onRegisterPressed() {
    if (_passwordController.text != _confirmPasswordController.text) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('两次密码输入不一致')));
      return;
    }
    context.read<AuthBloc>().add(
      AuthEvent.registerRequested(
        username: _usernameController.text.trim(),
        email: _emailController.text.trim(),
        password: _passwordController.text,
        nickname: _nicknameController.text.trim().isEmpty
            ? null
            : _nicknameController.text.trim(),
      ),
    );
  }
}
