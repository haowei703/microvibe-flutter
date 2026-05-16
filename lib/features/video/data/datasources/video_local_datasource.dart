import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:injectable/injectable.dart';
import '../models/video_upload_draft_model.dart';

abstract class VideoLocalDataSource {
  Future<void> saveDraft(VideoUploadDraftModel draft);
  Future<VideoUploadDraftModel?> getDraft();
  Future<void> clearDraft();
}

@LazySingleton(as: VideoLocalDataSource)
class VideoLocalDataSourceImpl implements VideoLocalDataSource {
  final SharedPreferences _prefs;
  static const String _draftKey = 'video_upload_draft';

  VideoLocalDataSourceImpl(this._prefs);

  @override
  Future<void> saveDraft(VideoUploadDraftModel draft) async {
    final jsonString = jsonEncode(draft.toJson());
    await _prefs.setString(_draftKey, jsonString);
  }

  @override
  Future<VideoUploadDraftModel?> getDraft() async {
    final jsonString = _prefs.getString(_draftKey);
    if (jsonString == null) return null;
    try {
      final jsonMap = jsonDecode(jsonString) as Map<String, dynamic>;
      return VideoUploadDraftModel.fromJson(jsonMap);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<void> clearDraft() async {
    await _prefs.remove(_draftKey);
  }
}
