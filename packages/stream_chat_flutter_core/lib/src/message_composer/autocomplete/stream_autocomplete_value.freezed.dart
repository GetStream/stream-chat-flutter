// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stream_autocomplete_value.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StreamAutocompleteValue<T extends Object> {
  /// Create a copy of StreamAutocompleteValue
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $StreamAutocompleteValueCopyWith<T, StreamAutocompleteValue<T>> get copyWith =>
      _$StreamAutocompleteValueCopyWithImpl<T, StreamAutocompleteValue<T>>(
        this as StreamAutocompleteValue<T>,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as StreamAutocompleteValue<T>;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is StreamAutocompleteValue<T> &&
            (identical(other.trigger, _this.trigger) || other.trigger == _this.trigger) &&
            (identical(other.query, _this.query) || other.query == _this.query) &&
            const DeepCollectionEquality().equals(
              other.options,
              _this.options,
            ) &&
            (identical(other.isLoading, _this.isLoading) || other.isLoading == _this.isLoading) &&
            const DeepCollectionEquality().equals(other.error, _this.error));
  }

  @override
  int get hashCode {
    final _this = this as StreamAutocompleteValue<T>;
    return Object.hash(
      runtimeType,
      _this.trigger,
      _this.query,
      const DeepCollectionEquality().hash(_this.options),
      _this.isLoading,
      const DeepCollectionEquality().hash(_this.error),
    );
  }

  @override
  String toString() {
    final _this = this as StreamAutocompleteValue<T>;
    return 'StreamAutocompleteValue<$T>(trigger: ${_this.trigger}, query: ${_this.query}, options: ${_this.options}, isLoading: ${_this.isLoading}, error: ${_this.error})';
  }
}

/// @nodoc
abstract mixin class $StreamAutocompleteValueCopyWith<T extends Object, $Res> {
  factory $StreamAutocompleteValueCopyWith(
    StreamAutocompleteValue<T> value,
    $Res Function(StreamAutocompleteValue<T>) _then,
  ) = _$StreamAutocompleteValueCopyWithImpl;
  @useResult
  $Res call({
    StreamAutocompleteTrigger<T> trigger,
    StreamAutocompleteQuery query,
    List<T> options,
    bool isLoading,
    Object? error,
  });

  $StreamAutocompleteQueryCopyWith<$Res> get query;
}

/// @nodoc
class _$StreamAutocompleteValueCopyWithImpl<T extends Object, $Res>
    implements $StreamAutocompleteValueCopyWith<T, $Res> {
  _$StreamAutocompleteValueCopyWithImpl(this._self, this._then);

  final StreamAutocompleteValue<T> _self;
  final $Res Function(StreamAutocompleteValue<T>) _then;

  /// Create a copy of StreamAutocompleteValue
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? trigger = null,
    Object? query = null,
    Object? options = null,
    Object? isLoading = null,
    Object? error = freezed,
  }) {
    return _then(
      StreamAutocompleteValue(
        trigger: null == trigger
            ? _self.trigger
            : trigger // ignore: cast_nullable_to_non_nullable
                  as StreamAutocompleteTrigger<T>,
        query: null == query
            ? _self.query
            : query // ignore: cast_nullable_to_non_nullable
                  as StreamAutocompleteQuery,
        options: null == options
            ? _self.options
            : options // ignore: cast_nullable_to_non_nullable
                  as List<T>,
        isLoading: null == isLoading
            ? _self.isLoading
            : isLoading // ignore: cast_nullable_to_non_nullable
                  as bool,
        error: freezed == error ? _self.error : error,
      ),
    );
  }

  /// Create a copy of StreamAutocompleteValue
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $StreamAutocompleteQueryCopyWith<$Res> get query {
    return $StreamAutocompleteQueryCopyWith<$Res>(_self.query, (value) {
      return _then(_self.copyWith(query: value));
    });
  }
}
