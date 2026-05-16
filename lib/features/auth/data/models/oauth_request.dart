import 'package:freezed_annotation/freezed_annotation.dart';

part 'oauth_request.freezed.dart';
part 'oauth_request.g.dart';

/// OAuth login request model
@freezed
sealed class OAuthRequest with _$OAuthRequest {
  const OAuthRequest._();

  const factory OAuthRequest({
    required String provider,
    @JsonKey(name: 'access_token') required String accessToken,
  }) = _OAuthRequest;

  factory OAuthRequest.fromJson(Map<String, dynamic> json) =>
      _$OAuthRequestFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$OAuthRequestToJson(this as _OAuthRequest);
}
