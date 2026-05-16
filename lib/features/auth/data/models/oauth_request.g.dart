// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'oauth_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OAuthRequest _$OAuthRequestFromJson(Map<String, dynamic> json) =>
    _OAuthRequest(
      provider: json['provider'] as String,
      accessToken: json['access_token'] as String,
    );

Map<String, dynamic> _$OAuthRequestToJson(_OAuthRequest instance) =>
    <String, dynamic>{
      'provider': instance.provider,
      'access_token': instance.accessToken,
    };
