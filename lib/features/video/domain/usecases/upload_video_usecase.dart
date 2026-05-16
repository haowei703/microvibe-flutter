import 'dart:typed_data';
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/usecases/usecase.dart';
import 'package:microvibe/features/video/domain/entities/video_entity.dart';
import 'package:microvibe/features/video/domain/repositories/video_repository.dart';

@lazySingleton
class UploadVideoUseCase implements UseCase<VideoEntity, UploadVideoParams> {
  final VideoRepository repository;

  UploadVideoUseCase(this.repository);

  @override
  Task<Either<Failure, VideoEntity>> call(UploadVideoParams params) {
    return repository.uploadVideo(
      filePath: params.filePath,
      fileBytes: params.fileBytes,
      fileName: params.fileName,
      coverPath: params.coverPath,
      coverBytes: params.coverBytes,
      coverName: params.coverName,
      title: params.title,
      description: params.description,
      categoryId: params.categoryId,
      tags: params.tags,
      isPublic: params.isPublic,
      allowComment: params.allowComment,
    );
  }
}

class UploadVideoParams extends Equatable {
  final String? filePath;
  final Uint8List? fileBytes;
  final String? fileName;
  final String? coverPath;
  final Uint8List? coverBytes;
  final String? coverName;
  final String? title;
  final String? description;
  final int? categoryId;
  final String? tags;
  final bool? isPublic;
  final bool? allowComment;

  const UploadVideoParams({
    this.filePath,
    this.fileBytes,
    this.fileName,
    this.coverPath,
    this.coverBytes,
    this.coverName,
    this.title,
    this.description,
    this.categoryId,
    this.tags,
    this.isPublic,
    this.allowComment,
  });

  @override
  List<Object?> get props => [
    filePath,
    fileBytes,
    fileName,
    coverPath,
    coverBytes,
    coverName,
    title,
    description,
    categoryId,
    tags,
    isPublic,
    allowComment,
  ];
}
