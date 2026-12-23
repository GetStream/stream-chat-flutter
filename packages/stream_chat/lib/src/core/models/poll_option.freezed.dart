// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'poll_option.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PollOption {
  /// Create a copy of PollOption
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PollOptionCopyWith<PollOption> get copyWith => _$PollOptionCopyWithImpl<PollOption>(this as PollOption, _$identity);

  @override
  bool operator ==(Object other) {
    final _this = this as PollOption;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PollOption &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            (identical(other.text, _this.text) || other.text == _this.text) &&
            const DeepCollectionEquality().equals(
              other.textI18n,
              _this.textI18n,
            ) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom));
  }

  @override
  int get hashCode {
    final _this = this as PollOption;
    return Object.hash(
      runtimeType,
      _this.id,
      _this.text,
      const DeepCollectionEquality().hash(_this.textI18n),
      const DeepCollectionEquality().hash(_this.custom),
    );
  }

  @override
  String toString() {
    final _this = this as PollOption;
    return 'PollOption(id: ${_this.id}, text: ${_this.text}, textI18n: ${_this.textI18n}, custom: ${_this.custom})';
  }
}

/// @nodoc
abstract mixin class $PollOptionCopyWith<$Res> {
  factory $PollOptionCopyWith(
    PollOption value,
    $Res Function(PollOption) _then,
  ) = _$PollOptionCopyWithImpl;
  @useResult
  $Res call({
    String? id,
    String text,
    Map<String, String>? textI18n,
    Map<String, Object?> custom,
  });
}

/// @nodoc
class _$PollOptionCopyWithImpl<$Res> implements $PollOptionCopyWith<$Res> {
  _$PollOptionCopyWithImpl(this._self, this._then);

  final PollOption _self;
  final $Res Function(PollOption) _then;

  /// Create a copy of PollOption
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? text = null,
    Object? textI18n = freezed,
    Object? custom = null,
  }) {
    return _then(
      PollOption(
        id: freezed == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String?,
        text: null == text
            ? _self.text
            : text // ignore: cast_nullable_to_non_nullable
                  as String,
        textI18n: freezed == textI18n
            ? _self.textI18n
            : textI18n // ignore: cast_nullable_to_non_nullable
                  as Map<String, String>?,
        custom: null == custom
            ? _self.custom
            : custom // ignore: cast_nullable_to_non_nullable
                  as Map<String, Object?>,
      ),
    );
  }
}
