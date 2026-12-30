// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stream_command_trigger.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StreamCommandOption {
  /// Create a copy of StreamCommandOption
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $StreamCommandOptionCopyWith<StreamCommandOption> get copyWith =>
      _$StreamCommandOptionCopyWithImpl<StreamCommandOption>(
        this as StreamCommandOption,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as StreamCommandOption;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is StreamCommandOption &&
            (identical(other.command, _this.command) || other.command == _this.command) &&
            (identical(other.blockedReason, _this.blockedReason) || other.blockedReason == _this.blockedReason));
  }

  @override
  int get hashCode {
    final _this = this as StreamCommandOption;
    return Object.hash(runtimeType, _this.command, _this.blockedReason);
  }

  @override
  String toString() {
    final _this = this as StreamCommandOption;
    return 'StreamCommandOption(command: ${_this.command}, blockedReason: ${_this.blockedReason})';
  }
}

/// @nodoc
abstract mixin class $StreamCommandOptionCopyWith<$Res> {
  factory $StreamCommandOptionCopyWith(
    StreamCommandOption value,
    $Res Function(StreamCommandOption) _then,
  ) = _$StreamCommandOptionCopyWithImpl;
  @useResult
  $Res call({Command command, CommandBlockedReason? blockedReason});
}

/// @nodoc
class _$StreamCommandOptionCopyWithImpl<$Res> implements $StreamCommandOptionCopyWith<$Res> {
  _$StreamCommandOptionCopyWithImpl(this._self, this._then);

  final StreamCommandOption _self;
  final $Res Function(StreamCommandOption) _then;

  /// Create a copy of StreamCommandOption
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? command = null, Object? blockedReason = freezed}) {
    return _then(
      StreamCommandOption(
        null == command
            ? _self.command
            : command // ignore: cast_nullable_to_non_nullable
                  as Command,
        blockedReason: freezed == blockedReason
            ? _self.blockedReason
            : blockedReason // ignore: cast_nullable_to_non_nullable
                  as CommandBlockedReason?,
      ),
    );
  }
}
