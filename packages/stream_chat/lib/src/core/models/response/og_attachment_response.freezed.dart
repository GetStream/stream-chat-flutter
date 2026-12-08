// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'og_attachment_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OGAttachmentResponse {
  /// Create a copy of OGAttachmentResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $OGAttachmentResponseCopyWith<OGAttachmentResponse> get copyWith =>
      _$OGAttachmentResponseCopyWithImpl<OGAttachmentResponse>(
        this as OGAttachmentResponse,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as OGAttachmentResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is OGAttachmentResponse &&
            (identical(other.duration, _this.duration) || other.duration == _this.duration) &&
            (identical(other.ogScrapeUrl, _this.ogScrapeUrl) || other.ogScrapeUrl == _this.ogScrapeUrl) &&
            (identical(other.assetUrl, _this.assetUrl) || other.assetUrl == _this.assetUrl) &&
            (identical(other.authorLink, _this.authorLink) || other.authorLink == _this.authorLink) &&
            (identical(other.authorName, _this.authorName) || other.authorName == _this.authorName) &&
            (identical(other.imageUrl, _this.imageUrl) || other.imageUrl == _this.imageUrl) &&
            (identical(other.text, _this.text) || other.text == _this.text) &&
            (identical(other.thumbUrl, _this.thumbUrl) || other.thumbUrl == _this.thumbUrl) &&
            (identical(other.title, _this.title) || other.title == _this.title) &&
            (identical(other.titleLink, _this.titleLink) || other.titleLink == _this.titleLink) &&
            (identical(other.type, _this.type) || other.type == _this.type));
  }

  @override
  int get hashCode {
    final _this = this as OGAttachmentResponse;
    return Object.hash(
      runtimeType,
      _this.duration,
      _this.ogScrapeUrl,
      _this.assetUrl,
      _this.authorLink,
      _this.authorName,
      _this.imageUrl,
      _this.text,
      _this.thumbUrl,
      _this.title,
      _this.titleLink,
      _this.type,
    );
  }

  @override
  String toString() {
    final _this = this as OGAttachmentResponse;
    return 'OGAttachmentResponse(duration: ${_this.duration}, ogScrapeUrl: ${_this.ogScrapeUrl}, assetUrl: ${_this.assetUrl}, authorLink: ${_this.authorLink}, authorName: ${_this.authorName}, imageUrl: ${_this.imageUrl}, text: ${_this.text}, thumbUrl: ${_this.thumbUrl}, title: ${_this.title}, titleLink: ${_this.titleLink}, type: ${_this.type})';
  }
}

/// @nodoc
abstract mixin class $OGAttachmentResponseCopyWith<$Res> {
  factory $OGAttachmentResponseCopyWith(
    OGAttachmentResponse value,
    $Res Function(OGAttachmentResponse) _then,
  ) = _$OGAttachmentResponseCopyWithImpl;
  @useResult
  $Res call({
    String duration,
    String ogScrapeUrl,
    String? assetUrl,
    String? authorLink,
    String? authorName,
    String? imageUrl,
    String? text,
    String? thumbUrl,
    String? title,
    String? titleLink,
    String? type,
  });
}

/// @nodoc
class _$OGAttachmentResponseCopyWithImpl<$Res> implements $OGAttachmentResponseCopyWith<$Res> {
  _$OGAttachmentResponseCopyWithImpl(this._self, this._then);

  final OGAttachmentResponse _self;
  final $Res Function(OGAttachmentResponse) _then;

  /// Create a copy of OGAttachmentResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? duration = null,
    Object? ogScrapeUrl = null,
    Object? assetUrl = freezed,
    Object? authorLink = freezed,
    Object? authorName = freezed,
    Object? imageUrl = freezed,
    Object? text = freezed,
    Object? thumbUrl = freezed,
    Object? title = freezed,
    Object? titleLink = freezed,
    Object? type = freezed,
  }) {
    return _then(
      OGAttachmentResponse(
        duration: null == duration
            ? _self.duration
            : duration // ignore: cast_nullable_to_non_nullable
                  as String,
        ogScrapeUrl: null == ogScrapeUrl
            ? _self.ogScrapeUrl
            : ogScrapeUrl // ignore: cast_nullable_to_non_nullable
                  as String,
        assetUrl: freezed == assetUrl
            ? _self.assetUrl
            : assetUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
        authorLink: freezed == authorLink
            ? _self.authorLink
            : authorLink // ignore: cast_nullable_to_non_nullable
                  as String?,
        authorName: freezed == authorName
            ? _self.authorName
            : authorName // ignore: cast_nullable_to_non_nullable
                  as String?,
        imageUrl: freezed == imageUrl
            ? _self.imageUrl
            : imageUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
        text: freezed == text
            ? _self.text
            : text // ignore: cast_nullable_to_non_nullable
                  as String?,
        thumbUrl: freezed == thumbUrl
            ? _self.thumbUrl
            : thumbUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
        title: freezed == title
            ? _self.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String?,
        titleLink: freezed == titleLink
            ? _self.titleLink
            : titleLink // ignore: cast_nullable_to_non_nullable
                  as String?,
        type: freezed == type
            ? _self.type
            : type // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}
