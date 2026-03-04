// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'audio_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

AudioEntity _$AudioEntityFromJson(Map<String, dynamic> json) {
  return _AudioEntity.fromJson(json);
}

/// @nodoc
mixin _$AudioEntity {
  int get id => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String? get summary => throw _privateConstructorUsedError;
  String get url => throw _privateConstructorUsedError;
  @JsonKey(name: 'file_ext')
  String? get fileExt => throw _privateConstructorUsedError;
  String get modified => throw _privateConstructorUsedError;

  /// Serializes this AudioEntity to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AudioEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AudioEntityCopyWith<AudioEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AudioEntityCopyWith<$Res> {
  factory $AudioEntityCopyWith(
    AudioEntity value,
    $Res Function(AudioEntity) then,
  ) = _$AudioEntityCopyWithImpl<$Res, AudioEntity>;
  @useResult
  $Res call({
    int id,
    String title,
    String? summary,
    String url,
    @JsonKey(name: 'file_ext') String? fileExt,
    String modified,
  });
}

/// @nodoc
class _$AudioEntityCopyWithImpl<$Res, $Val extends AudioEntity>
    implements $AudioEntityCopyWith<$Res> {
  _$AudioEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AudioEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? summary = freezed,
    Object? url = null,
    Object? fileExt = freezed,
    Object? modified = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int,
            title: null == title
                ? _value.title
                : title // ignore: cast_nullable_to_non_nullable
                      as String,
            summary: freezed == summary
                ? _value.summary
                : summary // ignore: cast_nullable_to_non_nullable
                      as String?,
            url: null == url
                ? _value.url
                : url // ignore: cast_nullable_to_non_nullable
                      as String,
            fileExt: freezed == fileExt
                ? _value.fileExt
                : fileExt // ignore: cast_nullable_to_non_nullable
                      as String?,
            modified: null == modified
                ? _value.modified
                : modified // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AudioEntityImplCopyWith<$Res>
    implements $AudioEntityCopyWith<$Res> {
  factory _$$AudioEntityImplCopyWith(
    _$AudioEntityImpl value,
    $Res Function(_$AudioEntityImpl) then,
  ) = __$$AudioEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int id,
    String title,
    String? summary,
    String url,
    @JsonKey(name: 'file_ext') String? fileExt,
    String modified,
  });
}

/// @nodoc
class __$$AudioEntityImplCopyWithImpl<$Res>
    extends _$AudioEntityCopyWithImpl<$Res, _$AudioEntityImpl>
    implements _$$AudioEntityImplCopyWith<$Res> {
  __$$AudioEntityImplCopyWithImpl(
    _$AudioEntityImpl _value,
    $Res Function(_$AudioEntityImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AudioEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? summary = freezed,
    Object? url = null,
    Object? fileExt = freezed,
    Object? modified = null,
  }) {
    return _then(
      _$AudioEntityImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        title: null == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        summary: freezed == summary
            ? _value.summary
            : summary // ignore: cast_nullable_to_non_nullable
                  as String?,
        url: null == url
            ? _value.url
            : url // ignore: cast_nullable_to_non_nullable
                  as String,
        fileExt: freezed == fileExt
            ? _value.fileExt
            : fileExt // ignore: cast_nullable_to_non_nullable
                  as String?,
        modified: null == modified
            ? _value.modified
            : modified // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AudioEntityImpl implements _AudioEntity {
  const _$AudioEntityImpl({
    required this.id,
    required this.title,
    this.summary,
    required this.url,
    @JsonKey(name: 'file_ext') this.fileExt,
    required this.modified,
  });

  factory _$AudioEntityImpl.fromJson(Map<String, dynamic> json) =>
      _$$AudioEntityImplFromJson(json);

  @override
  final int id;
  @override
  final String title;
  @override
  final String? summary;
  @override
  final String url;
  @override
  @JsonKey(name: 'file_ext')
  final String? fileExt;
  @override
  final String modified;

  @override
  String toString() {
    return 'AudioEntity(id: $id, title: $title, summary: $summary, url: $url, fileExt: $fileExt, modified: $modified)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AudioEntityImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.summary, summary) || other.summary == summary) &&
            (identical(other.url, url) || other.url == url) &&
            (identical(other.fileExt, fileExt) || other.fileExt == fileExt) &&
            (identical(other.modified, modified) ||
                other.modified == modified));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, title, summary, url, fileExt, modified);

  /// Create a copy of AudioEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AudioEntityImplCopyWith<_$AudioEntityImpl> get copyWith =>
      __$$AudioEntityImplCopyWithImpl<_$AudioEntityImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AudioEntityImplToJson(this);
  }
}

abstract class _AudioEntity implements AudioEntity {
  const factory _AudioEntity({
    required final int id,
    required final String title,
    final String? summary,
    required final String url,
    @JsonKey(name: 'file_ext') final String? fileExt,
    required final String modified,
  }) = _$AudioEntityImpl;

  factory _AudioEntity.fromJson(Map<String, dynamic> json) =
      _$AudioEntityImpl.fromJson;

  @override
  int get id;
  @override
  String get title;
  @override
  String? get summary;
  @override
  String get url;
  @override
  @JsonKey(name: 'file_ext')
  String? get fileExt;
  @override
  String get modified;

  /// Create a copy of AudioEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AudioEntityImplCopyWith<_$AudioEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
