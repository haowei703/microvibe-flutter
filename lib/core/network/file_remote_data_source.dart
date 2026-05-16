import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/network/api_response.dart';
import 'package:microvibe/core/utils/api_helper.dart';
import 'package:retrofit/retrofit.dart';

part 'file_remote_data_source.freezed.dart';
part 'file_remote_data_source.g.dart';

@freezed
sealed class FileUploadResponse with _$FileUploadResponse {
  const factory FileUploadResponse({required String url}) = _FileUploadResponse;

  factory FileUploadResponse.fromJson(Map<String, dynamic> json) =>
      _$FileUploadResponseFromJson(json);
}

@RestApi()
abstract class FileApiClient {
  factory FileApiClient(Dio dio, {String baseUrl}) = _FileApiClient;

  @POST('/api/v1/upload/image')
  @MultiPart()
  Future<ApiResponse<FileUploadResponse>> uploadImage(
    @Part(name: 'image') MultipartFile file,
  );

  @POST('/api/v1/upload/video')
  @MultiPart()
  Future<ApiResponse<FileUploadResponse>> uploadVideo(
    @Part(name: 'video') MultipartFile file,
  );

  @POST('/api/v1/upload/audio')
  @MultiPart()
  Future<ApiResponse<FileUploadResponse>> uploadAudio(
    @Part(name: 'audio') MultipartFile file,
  );
}

abstract class FileRemoteDataSource {
  Task<Either<Failure, String>> uploadFile(String filePath);
}

@LazySingleton(as: FileRemoteDataSource)
class FileRemoteDataSourceImpl implements FileRemoteDataSource {
  final FileApiClient apiClient;

  FileRemoteDataSourceImpl(Dio dio) : apiClient = FileApiClient(dio);

  @override
  Task<Either<Failure, String>> uploadFile(String filePath) {
    return Task(() async {
      try {
        final file = await MultipartFile.fromFile(filePath);
        final extension = filePath.split('.').last.toLowerCase();

        Future<ApiResponse<FileUploadResponse>> Function() uploadCall;

        if (['jpg', 'jpeg', 'png', 'gif', 'webp'].contains(extension)) {
          uploadCall = () => apiClient.uploadImage(file);
        } else if ([
          'mp4',
          'mov',
          'avi',
          'wmv',
          'flv',
          'mkv',
          'webm',
        ].contains(extension)) {
          uploadCall = () => apiClient.uploadVideo(file);
        } else if ([
          'mp3',
          'wav',
          'aac',
          'm4a',
          'ogg',
          'amr',
        ].contains(extension)) {
          uploadCall = () => apiClient.uploadAudio(file);
        } else {
          uploadCall = () => apiClient.uploadImage(file);
        }

        final result = await apiCall(
          uploadCall,
          tag: 'FileAPI.uploadFile',
        ).run();

        return result.map((response) => response.url);
      } catch (e) {
        return left(ServerFailure('文件上传失败: $e'));
      }
    });
  }
}
