import 'package:freezed_annotation/freezed_annotation.dart';

part 'audio_entity.freezed.dart';
part 'audio_entity.g.dart';

@freezed
class AudioEntity with _$AudioEntity {
  const factory AudioEntity({
    required int id,
    required String title,
    String? summary,
    required String url,
    @JsonKey(name: 'file_ext') String? fileExt,
    required String modified,
  }) = _AudioEntity;

  factory AudioEntity.fromJson(Map<String, dynamic> json) =>
      _$AudioEntityFromJson(json);
}
