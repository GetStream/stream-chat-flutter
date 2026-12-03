// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stream_message_composer_autocomplete_source.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StreamMessageComposerAutocompleteQuery {
  String get text;
  Channel get channel;
  MessageComposerValue get value;

  /// Create a copy of StreamMessageComposerAutocompleteQuery
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $StreamMessageComposerAutocompleteQueryCopyWith<StreamMessageComposerAutocompleteQuery> get copyWith =>
      _$StreamMessageComposerAutocompleteQueryCopyWithImpl<StreamMessageComposerAutocompleteQuery>(
        this as StreamMessageComposerAutocompleteQuery,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is StreamMessageComposerAutocompleteQuery &&
            (identical(other.text, text) || other.text == text) &&
            (identical(other.channel, channel) || other.channel == channel) &&
            (identical(other.value, value) || other.value == value));
  }

  @override
  int get hashCode => Object.hash(runtimeType, text, channel, value);

  @override
  String toString() {
    return 'StreamMessageComposerAutocompleteQuery(text: $text, channel: $channel, value: $value)';
  }
}

/// @nodoc
abstract mixin class $StreamMessageComposerAutocompleteQueryCopyWith<$Res> {
  factory $StreamMessageComposerAutocompleteQueryCopyWith(
    StreamMessageComposerAutocompleteQuery value,
    $Res Function(StreamMessageComposerAutocompleteQuery) _then,
  ) = _$StreamMessageComposerAutocompleteQueryCopyWithImpl;
  @useResult
  $Res call({String text, Channel channel, MessageComposerValue value});
}

/// @nodoc
class _$StreamMessageComposerAutocompleteQueryCopyWithImpl<$Res>
    implements $StreamMessageComposerAutocompleteQueryCopyWith<$Res> {
  _$StreamMessageComposerAutocompleteQueryCopyWithImpl(this._self, this._then);

  final StreamMessageComposerAutocompleteQuery _self;
  final $Res Function(StreamMessageComposerAutocompleteQuery) _then;

  /// Create a copy of StreamMessageComposerAutocompleteQuery
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? text = null,
    Object? channel = null,
    Object? value = null,
  }) {
    return _then(
      StreamMessageComposerAutocompleteQuery(
        text: null == text
            ? _self.text
            : text // ignore: cast_nullable_to_non_nullable
                  as String,
        channel: null == channel
            ? _self.channel
            : channel // ignore: cast_nullable_to_non_nullable
                  as Channel,
        value: null == value
            ? _self.value
            : value // ignore: cast_nullable_to_non_nullable
                  as MessageComposerValue,
      ),
    );
  }
}
