import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:microvibe/core/di/injection.dart';
import 'package:microvibe/features/auth/domain/entities/user_entity.dart';
import 'package:microvibe/features/auth/domain/usecases/get_user_by_id_usecase.dart';
import 'package:microvibe/features/auth/domain/usecases/update_user_profile.dart';
import 'package:microvibe/features/auth/domain/usecases/update_privacy_settings.dart';
import 'package:microvibe/features/social/domain/usecases/follow_user_usecase.dart';

import 'package:image_picker/image_picker.dart';
import 'package:microvibe/features/auth/domain/usecases/upload_image_usecase.dart';
import 'package:microvibe/features/video/presentation/bloc/video_action_bus.dart';
import 'package:microvibe/features/auth/presentation/bloc/auth_bloc.dart';

part 'profile_event.dart';
part 'profile_state.dart';
part 'profile_bloc.freezed.dart';

@injectable
class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final GetUserByIdUseCase _getUserByIdUseCase;
  final FollowUserUseCase _followUserUseCase;
  final UpdateUserProfileUseCase _updateUserProfileUseCase;
  final UpdatePrivacySettingsUseCase _updatePrivacySettingsUseCase;
  final UploadImageUseCase _uploadImageUseCase;
  final AuthBloc _authBloc;
  StreamSubscription<AuthState>? _authSubscription;

  ProfileBloc({
    required GetUserByIdUseCase getUserByIdUseCase,
    required FollowUserUseCase followUserUseCase,
    required UpdateUserProfileUseCase updateUserProfileUseCase,
    required UpdatePrivacySettingsUseCase updatePrivacySettingsUseCase,
    required UploadImageUseCase uploadImageUseCase,
    required AuthBloc authBloc,
  }) : _getUserByIdUseCase = getUserByIdUseCase,
       _followUserUseCase = followUserUseCase,
       _updateUserProfileUseCase = updateUserProfileUseCase,
       _updatePrivacySettingsUseCase = updatePrivacySettingsUseCase,
       _uploadImageUseCase = uploadImageUseCase,
       _authBloc = authBloc,
       super(ProfileState.initial()) {
    on<_LoadProfile>(_onLoadProfile);
    on<_LoadProfileWithUser>(_onLoadProfileWithUser);
    on<_Refresh>(_onRefresh);
    on<_TabChanged>(_onTabChanged);
    on<_ToggleFollow>(_onToggleFollow);
    on<_UpdateProfile>(_onUpdateProfile);
    on<_UpdatePrivacy>(_onUpdatePrivacy);
    on<_UpdateAvatar>(_onUpdateAvatar);
    on<_UpdateBackgroundImage>(_onUpdateBackgroundImage);

    // 订阅 AuthBloc：当 AuthBloc 中的 user 变化（如更新资料）且与本页是同一人时，自动同步
    _authSubscription = _authBloc.stream.listen((authState) {
      authState.maybeWhen(
        authenticated: (authUser) {
          final currentUser = state.user;
          if (currentUser != null &&
              currentUser.id == authUser.id &&
              currentUser != authUser) {
            add(ProfileEvent.loadProfileWithUser(user: authUser));
          }
        },
        orElse: () {},
      );
    });
  }

  @override
  Future<void> close() {
    _authSubscription?.cancel();
    return super.close();
  }

  void _onLoadProfileWithUser(
    _LoadProfileWithUser event,
    Emitter<ProfileState> emit,
  ) {
    emit(state.copyWith(status: ProfileStatus.success, user: event.user));
  }

  Future<void> _onLoadProfile(
    _LoadProfile event,
    Emitter<ProfileState> emit,
  ) async {
    emit(state.copyWith(status: ProfileStatus.loading));

    final result = await _getUserByIdUseCase(
      GetUserByIdParams(userId: event.userId),
    ).run();

    await result.fold(
      (failure) async {
        emit(
          state.copyWith(
            status: ProfileStatus.failure,
            errorMessage: failure.message,
          ),
        );
      },
      (user) async {
        emit(state.copyWith(status: ProfileStatus.success, user: user));
      },
    );
  }

  void _onTabChanged(_TabChanged event, Emitter<ProfileState> emit) {
    emit(state.copyWith(currentTabIndex: event.index));
  }

  Future<void> _onRefresh(_Refresh event, Emitter<ProfileState> emit) async {
    if (state.user != null) {
      await _onLoadProfile(_LoadProfile(userId: state.user!.id), emit);
    }
  }

  Future<void> _onToggleFollow(
    _ToggleFollow event,
    Emitter<ProfileState> emit,
  ) async {
    final user = state.user;
    if (user == null) return;

    // Optimistic UI update
    final updatedUser = user.copyWith(
      isFollowed: event.isFollow,
      followerCount: event.isFollow
          ? user.followerCount + 1
          : user.followerCount - 1,
    );
    emit(state.copyWith(user: updatedUser));

    final result = await _followUserUseCase(
      FollowUserParams(userId: event.userId, isFollow: event.isFollow),
    ).run();

    result.fold(
      (failure) {
        // Rollback on failure
        emit(state.copyWith(user: user, errorMessage: failure.message));
      },
      (_) {
        getIt<VideoActionBus>().fire(
          FollowSignal(userId: event.userId, isFollowing: event.isFollow),
        );
      },
    );
  }

  Future<void> _onUpdateProfile(
    _UpdateProfile event,
    Emitter<ProfileState> emit,
  ) async {
    final user = state.user;
    if (user == null) return;

    emit(state.copyWith(status: ProfileStatus.loading));

    final result = await _updateUserProfileUseCase(
      UpdateUserProfileParams(
        nickname: event.nickname,
        bio: event.bio,
        avatar: event.avatar,
        backgroundImage: event.backgroundImage,
        gender: event.gender,
        birthdate: event.birthdate,
        province: event.province,
        city: event.city,
      ),
    ).run();

    result.fold(
      (failure) {
        emit(
          state.copyWith(
            status: ProfileStatus.failure,
            errorMessage: failure.message,
          ),
        );
      },
      (updatedUser) {
        _authBloc.add(AuthEvent.userChanged(updatedUser));
        emit(state.copyWith(status: ProfileStatus.success, user: updatedUser));
      },
    );
  }

  Future<void> _onUpdatePrivacy(
    _UpdatePrivacy event,
    Emitter<ProfileState> emit,
  ) async {
    final user = state.user;
    if (user == null) return;

    // 乐观更新
    final optimistic = user.copyWith(
      showFavorites: event.showFavorites ?? user.showFavorites,
      showLikes: event.showLikes ?? user.showLikes,
      showFollowing: event.showFollowing ?? user.showFollowing,
      showFollowers: event.showFollowers ?? user.showFollowers,
    );
    emit(state.copyWith(user: optimistic));

    final result = await _updatePrivacySettingsUseCase(
      UpdatePrivacySettingsParams(
        showFavorites: event.showFavorites,
        showLikes: event.showLikes,
        showFollowing: event.showFollowing,
        showFollowers: event.showFollowers,
      ),
    ).run();

    result.fold(
      (failure) {
        // 回滚
        emit(state.copyWith(user: user, errorMessage: failure.message));
      },
      (updatedUser) {
        _authBloc.add(AuthEvent.userChanged(updatedUser));
        emit(state.copyWith(status: ProfileStatus.success, user: updatedUser));
      },
    );
  }

  Future<void> _onUpdateAvatar(
    _UpdateAvatar event,
    Emitter<ProfileState> emit,
  ) async {
    final user = state.user;
    if (user == null) return;

    final picker = ImagePicker();
    final XFile? image = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
      maxWidth: 1000,
      maxHeight: 1000,
    );

    if (image == null) return;

    emit(state.copyWith(status: ProfileStatus.loading));

    // 1. Upload the image
    final uploadResult = await _uploadImageUseCase(image.path).run();

    await uploadResult.fold(
      (failure) async {
        emit(
          state.copyWith(
            status: ProfileStatus.failure,
            errorMessage: '头像上传失败: ${failure.message}',
          ),
        );
      },
      (avatarUrl) async {
        // 2. Update user profile with the new avatar URL
        final updateResult = await _updateUserProfileUseCase(
          UpdateUserProfileParams(avatar: avatarUrl),
        ).run();

        await updateResult.fold(
          (failure) async {
            emit(
              state.copyWith(
                status: ProfileStatus.failure,
                errorMessage: '资料更新失败: ${failure.message}',
              ),
            );
          },
          (updatedUser) async {
            // 3. Update AuthBloc to keep global state in sync
            _authBloc.add(AuthEvent.userChanged(updatedUser));

            emit(
              state.copyWith(status: ProfileStatus.success, user: updatedUser),
            );
          },
        );
      },
    );
  }

  Future<void> _onUpdateBackgroundImage(
    _UpdateBackgroundImage event,
    Emitter<ProfileState> emit,
  ) async {
    final user = state.user;
    if (user == null) return;

    final picker = ImagePicker();
    final XFile? image = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
      maxWidth: 1920,
      maxHeight: 1080,
    );

    if (image == null) return;

    emit(state.copyWith(status: ProfileStatus.loading));

    // 1. Upload the image
    final uploadResult = await _uploadImageUseCase(image.path).run();

    await uploadResult.fold(
      (failure) async {
        emit(
          state.copyWith(
            status: ProfileStatus.failure,
            errorMessage: '背景图上传失败: ${failure.message}',
          ),
        );
      },
      (backgroundImageUrl) async {
        // 2. Update user profile with the new background image URL
        final updateResult = await _updateUserProfileUseCase(
          UpdateUserProfileParams(backgroundImage: backgroundImageUrl),
        ).run();

        await updateResult.fold(
          (failure) async {
            emit(
              state.copyWith(
                status: ProfileStatus.failure,
                errorMessage: '资料更新失败: ${failure.message}',
              ),
            );
          },
          (updatedUser) async {
            // 3. Update AuthBloc to keep global state in sync
            _authBloc.add(AuthEvent.userChanged(updatedUser));

            emit(
              state.copyWith(status: ProfileStatus.success, user: updatedUser),
            );
          },
        );
      },
    );
  }
}
