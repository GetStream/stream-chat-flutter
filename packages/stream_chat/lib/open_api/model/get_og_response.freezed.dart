// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'get_og_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GetOGResponse {
  List<Action>? get actions;
  String? get assetUrl;
  String? get authorIcon;
  String? get authorLink;
  String? get authorName;
  String? get color;
  Map<String, Object?> get custom;
  String get duration;
  String? get fallback;
  List<Field>? get fields;
  String? get footer;
  String? get footerIcon;
  Images? get giphy;
  String? get imageUrl;
  String? get ogScrapeUrl;
  int? get originalHeight;
  int? get originalWidth;
  String? get pretext;
  String? get text;
  String? get thumbUrl;
  String? get title;
  String? get titleLink;
  String? get type;
  AttachmentTranscriptResponse? get voiceTranscript;

  /// Create a copy of GetOGResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GetOGResponseCopyWith<GetOGResponse> get copyWith => _$GetOGResponseCopyWithImpl<GetOGResponse>(
    this as GetOGResponse,
    _$identity,
  );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GetOGResponse &&
            const DeepCollectionEquality().equals(other.actions, actions) &&
            (identical(other.assetUrl, assetUrl) || other.assetUrl == assetUrl) &&
            (identical(other.authorIcon, authorIcon) || other.authorIcon == authorIcon) &&
            (identical(other.authorLink, authorLink) || other.authorLink == authorLink) &&
            (identical(other.authorName, authorName) || other.authorName == authorName) &&
            (identical(other.color, color) || other.color == color) &&
            const DeepCollectionEquality().equals(other.custom, custom) &&
            (identical(other.duration, duration) || other.duration == duration) &&
            (identical(other.fallback, fallback) || other.fallback == fallback) &&
            const DeepCollectionEquality().equals(other.fields, fields) &&
            (identical(other.footer, footer) || other.footer == footer) &&
            (identical(other.footerIcon, footerIcon) || other.footerIcon == footerIcon) &&
            (identical(other.giphy, giphy) || other.giphy == giphy) &&
            (identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl) &&
            (identical(other.ogScrapeUrl, ogScrapeUrl) || other.ogScrapeUrl == ogScrapeUrl) &&
            (identical(other.originalHeight, originalHeight) || other.originalHeight == originalHeight) &&
            (identical(other.originalWidth, originalWidth) || other.originalWidth == originalWidth) &&
            (identical(other.pretext, pretext) || other.pretext == pretext) &&
            (identical(other.text, text) || other.text == text) &&
            (identical(other.thumbUrl, thumbUrl) || other.thumbUrl == thumbUrl) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.titleLink, titleLink) || other.titleLink == titleLink) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.voiceTranscript, voiceTranscript) || other.voiceTranscript == voiceTranscript));
  }

  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    const DeepCollectionEquality().hash(actions),
    assetUrl,
    authorIcon,
    authorLink,
    authorName,
    color,
    const DeepCollectionEquality().hash(custom),
    duration,
    fallback,
    const DeepCollectionEquality().hash(fields),
    footer,
    footerIcon,
    giphy,
    imageUrl,
    ogScrapeUrl,
    originalHeight,
    originalWidth,
    pretext,
    text,
    thumbUrl,
    title,
    titleLink,
    type,
    voiceTranscript,
  ]);

  @override
  String toString() {
    return 'GetOGResponse(actions: $actions, assetUrl: $assetUrl, authorIcon: $authorIcon, authorLink: $authorLink, authorName: $authorName, color: $color, custom: $custom, duration: $duration, fallback: $fallback, fields: $fields, footer: $footer, footerIcon: $footerIcon, giphy: $giphy, imageUrl: $imageUrl, ogScrapeUrl: $ogScrapeUrl, originalHeight: $originalHeight, originalWidth: $originalWidth, pretext: $pretext, text: $text, thumbUrl: $thumbUrl, title: $title, titleLink: $titleLink, type: $type, voiceTranscript: $voiceTranscript)';
  }
}

/// @nodoc
abstract mixin class $GetOGResponseCopyWith<$Res> {
  factory $GetOGResponseCopyWith(
    GetOGResponse value,
    $Res Function(GetOGResponse) _then,
  ) = _$GetOGResponseCopyWithImpl;
  @useResult
  $Res call({
    List<Action>? actions,
    String? assetUrl,
    String? authorIcon,
    String? authorLink,
    String? authorName,
    String? color,
    Map<String, Object?> custom,
    String duration,
    String? fallback,
    List<Field>? fields,
    String? footer,
    String? footerIcon,
    Images? giphy,
    String? imageUrl,
    String? ogScrapeUrl,
    int? originalHeight,
    int? originalWidth,
    String? pretext,
    String? text,
    String? thumbUrl,
    String? title,
    String? titleLink,
    String? type,
    AttachmentTranscriptResponse? voiceTranscript,
  });
}

/// @nodoc
class _$GetOGResponseCopyWithImpl<$Res> implements $GetOGResponseCopyWith<$Res> {
  _$GetOGResponseCopyWithImpl(this._self, this._then);

  final GetOGResponse _self;
  final $Res Function(GetOGResponse) _then;

  /// Create a copy of GetOGResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? actions = freezed,
    Object? assetUrl = freezed,
    Object? authorIcon = freezed,
    Object? authorLink = freezed,
    Object? authorName = freezed,
    Object? color = freezed,
    Object? custom = null,
    Object? duration = null,
    Object? fallback = freezed,
    Object? fields = freezed,
    Object? footer = freezed,
    Object? footerIcon = freezed,
    Object? giphy = freezed,
    Object? imageUrl = freezed,
    Object? ogScrapeUrl = freezed,
    Object? originalHeight = freezed,
    Object? originalWidth = freezed,
    Object? pretext = freezed,
    Object? text = freezed,
    Object? thumbUrl = freezed,
    Object? title = freezed,
    Object? titleLink = freezed,
    Object? type = freezed,
    Object? voiceTranscript = freezed,
  }) {
    return _then(
      GetOGResponse(
        actions: freezed == actions
            ? _self.actions
            : actions // ignore: cast_nullable_to_non_nullable
                  as List<Action>?,
        assetUrl: freezed == assetUrl
            ? _self.assetUrl
            : assetUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
        authorIcon: freezed == authorIcon
            ? _self.authorIcon
            : authorIcon // ignore: cast_nullable_to_non_nullable
                  as String?,
        authorLink: freezed == authorLink
            ? _self.authorLink
            : authorLink // ignore: cast_nullable_to_non_nullable
                  as String?,
        authorName: freezed == authorName
            ? _self.authorName
            : authorName // ignore: cast_nullable_to_non_nullable
                  as String?,
        color: freezed == color
            ? _self.color
            : color // ignore: cast_nullable_to_non_nullable
                  as String?,
        custom: null == custom
            ? _self.custom
            : custom // ignore: cast_nullable_to_non_nullable
                  as Map<String, Object?>,
        duration: null == duration
            ? _self.duration
            : duration // ignore: cast_nullable_to_non_nullable
                  as String,
        fallback: freezed == fallback
            ? _self.fallback
            : fallback // ignore: cast_nullable_to_non_nullable
                  as String?,
        fields: freezed == fields
            ? _self.fields
            : fields // ignore: cast_nullable_to_non_nullable
                  as List<Field>?,
        footer: freezed == footer
            ? _self.footer
            : footer // ignore: cast_nullable_to_non_nullable
                  as String?,
        footerIcon: freezed == footerIcon
            ? _self.footerIcon
            : footerIcon // ignore: cast_nullable_to_non_nullable
                  as String?,
        giphy: freezed == giphy
            ? _self.giphy
            : giphy // ignore: cast_nullable_to_non_nullable
                  as Images?,
        imageUrl: freezed == imageUrl
            ? _self.imageUrl
            : imageUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
        ogScrapeUrl: freezed == ogScrapeUrl
            ? _self.ogScrapeUrl
            : ogScrapeUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
        originalHeight: freezed == originalHeight
            ? _self.originalHeight
            : originalHeight // ignore: cast_nullable_to_non_nullable
                  as int?,
        originalWidth: freezed == originalWidth
            ? _self.originalWidth
            : originalWidth // ignore: cast_nullable_to_non_nullable
                  as int?,
        pretext: freezed == pretext
            ? _self.pretext
            : pretext // ignore: cast_nullable_to_non_nullable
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
        voiceTranscript: freezed == voiceTranscript
            ? _self.voiceTranscript
            : voiceTranscript // ignore: cast_nullable_to_non_nullable
                  as AttachmentTranscriptResponse?,
      ),
    );
  }
}
