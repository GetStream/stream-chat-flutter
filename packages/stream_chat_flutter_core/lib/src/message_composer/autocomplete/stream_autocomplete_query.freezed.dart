// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stream_autocomplete_query.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StreamAutocompleteQuery {
  /// Create a copy of StreamAutocompleteQuery
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $StreamAutocompleteQueryCopyWith<StreamAutocompleteQuery> get copyWith =>
      _$StreamAutocompleteQueryCopyWithImpl<StreamAutocompleteQuery>(
        this as StreamAutocompleteQuery,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as StreamAutocompleteQuery;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is StreamAutocompleteQuery &&
            (identical(other.text, _this.text) || other.text == _this.text) &&
            (identical(other.range, _this.range) || other.range == _this.range));
  }

  @override
  int get hashCode {
    final _this = this as StreamAutocompleteQuery;
    return Object.hash(runtimeType, _this.text, _this.range);
  }

  @override
  String toString() {
    final _this = this as StreamAutocompleteQuery;
    return 'StreamAutocompleteQuery(text: ${_this.text}, range: ${_this.range})';
  }
}

/// @nodoc
abstract mixin class $StreamAutocompleteQueryCopyWith<$Res> {
  factory $StreamAutocompleteQueryCopyWith(
    StreamAutocompleteQuery value,
    $Res Function(StreamAutocompleteQuery) _then,
  ) = _$StreamAutocompleteQueryCopyWithImpl;
  @useResult
  $Res call({String text, TextRange range});
}

/// @nodoc
class _$StreamAutocompleteQueryCopyWithImpl<$Res> implements $StreamAutocompleteQueryCopyWith<$Res> {
  _$StreamAutocompleteQueryCopyWithImpl(this._self, this._then);

  final StreamAutocompleteQuery _self;
  final $Res Function(StreamAutocompleteQuery) _then;

  /// Create a copy of StreamAutocompleteQuery
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? text = null, Object? range = null}) {
    return _then(
      StreamAutocompleteQuery(
        text: null == text
            ? _self.text
            : text // ignore: cast_nullable_to_non_nullable
                  as String,
        range: null == range
            ? _self.range
            : range // ignore: cast_nullable_to_non_nullable
                  as TextRange,
      ),
    );
  }
}
