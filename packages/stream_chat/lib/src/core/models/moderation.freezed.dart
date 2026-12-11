// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'moderation.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Moderation {
  /// Create a copy of Moderation
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ModerationCopyWith<Moderation> get copyWith => _$ModerationCopyWithImpl<Moderation>(this as Moderation, _$identity);

  @override
  bool operator ==(Object other) {
    final _this = this as Moderation;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Moderation &&
            (identical(other.action, _this.action) || other.action == _this.action) &&
            (identical(other.originalText, _this.originalText) || other.originalText == _this.originalText) &&
            const DeepCollectionEquality().equals(
              other.textHarms,
              _this.textHarms,
            ) &&
            const DeepCollectionEquality().equals(
              other.imageHarms,
              _this.imageHarms,
            ) &&
            (identical(other.blocklistMatched, _this.blocklistMatched) ||
                other.blocklistMatched == _this.blocklistMatched) &&
            (identical(
                  other.semanticFilterMatched,
                  _this.semanticFilterMatched,
                ) ||
                other.semanticFilterMatched == _this.semanticFilterMatched) &&
            (identical(
                  other.platformCircumvented,
                  _this.platformCircumvented,
                ) ||
                other.platformCircumvented == _this.platformCircumvented));
  }

  @override
  int get hashCode {
    final _this = this as Moderation;
    return Object.hash(
      runtimeType,
      _this.action,
      _this.originalText,
      const DeepCollectionEquality().hash(_this.textHarms),
      const DeepCollectionEquality().hash(_this.imageHarms),
      _this.blocklistMatched,
      _this.semanticFilterMatched,
      _this.platformCircumvented,
    );
  }

  @override
  String toString() {
    final _this = this as Moderation;
    return 'Moderation(action: ${_this.action}, originalText: ${_this.originalText}, textHarms: ${_this.textHarms}, imageHarms: ${_this.imageHarms}, blocklistMatched: ${_this.blocklistMatched}, semanticFilterMatched: ${_this.semanticFilterMatched}, platformCircumvented: ${_this.platformCircumvented})';
  }
}

/// @nodoc
abstract mixin class $ModerationCopyWith<$Res> {
  factory $ModerationCopyWith(
    Moderation value,
    $Res Function(Moderation) _then,
  ) = _$ModerationCopyWithImpl;
  @useResult
  $Res call({
    ModerationAction action,
    String originalText,
    List<String>? textHarms,
    List<String>? imageHarms,
    String? blocklistMatched,
    String? semanticFilterMatched,
    bool platformCircumvented,
  });
}

/// @nodoc
class _$ModerationCopyWithImpl<$Res> implements $ModerationCopyWith<$Res> {
  _$ModerationCopyWithImpl(this._self, this._then);

  final Moderation _self;
  final $Res Function(Moderation) _then;

  /// Create a copy of Moderation
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? action = null,
    Object? originalText = null,
    Object? textHarms = freezed,
    Object? imageHarms = freezed,
    Object? blocklistMatched = freezed,
    Object? semanticFilterMatched = freezed,
    Object? platformCircumvented = null,
  }) {
    return _then(
      Moderation(
        action: null == action
            ? _self.action
            : action // ignore: cast_nullable_to_non_nullable
                  as ModerationAction,
        originalText: null == originalText
            ? _self.originalText
            : originalText // ignore: cast_nullable_to_non_nullable
                  as String,
        textHarms: freezed == textHarms
            ? _self.textHarms
            : textHarms // ignore: cast_nullable_to_non_nullable
                  as List<String>?,
        imageHarms: freezed == imageHarms
            ? _self.imageHarms
            : imageHarms // ignore: cast_nullable_to_non_nullable
                  as List<String>?,
        blocklistMatched: freezed == blocklistMatched
            ? _self.blocklistMatched
            : blocklistMatched // ignore: cast_nullable_to_non_nullable
                  as String?,
        semanticFilterMatched: freezed == semanticFilterMatched
            ? _self.semanticFilterMatched
            : semanticFilterMatched // ignore: cast_nullable_to_non_nullable
                  as String?,
        platformCircumvented: null == platformCircumvented
            ? _self.platformCircumvented
            : platformCircumvented // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}
