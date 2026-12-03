// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stream_mention_autocomplete_source.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MentionOption {
  StreamMention get mention;

  /// Create a copy of MentionOption
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MentionOptionCopyWith<MentionOption> get copyWith => _$MentionOptionCopyWithImpl<MentionOption>(
    this as MentionOption,
    _$identity,
  );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MentionOption &&
            (identical(other.mention, mention) || other.mention == mention));
  }

  @override
  int get hashCode => Object.hash(runtimeType, mention);

  @override
  String toString() {
    return 'MentionOption(mention: $mention)';
  }
}

/// @nodoc
abstract mixin class $MentionOptionCopyWith<$Res> {
  factory $MentionOptionCopyWith(
    MentionOption value,
    $Res Function(MentionOption) _then,
  ) = _$MentionOptionCopyWithImpl;
  @useResult
  $Res call({StreamMention mention});
}

/// @nodoc
class _$MentionOptionCopyWithImpl<$Res> implements $MentionOptionCopyWith<$Res> {
  _$MentionOptionCopyWithImpl(this._self, this._then);

  final MentionOption _self;
  final $Res Function(MentionOption) _then;

  /// Create a copy of MentionOption
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? mention = null}) {
    return _then(
      MentionOption(
        null == mention
            ? _self.mention
            : mention // ignore: cast_nullable_to_non_nullable
                  as StreamMention,
      ),
    );
  }
}
