// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stream_command_autocomplete_source.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CommandOption {
  Command get command;
  CommandBlockedReason? get blockedReason;

  /// Create a copy of CommandOption
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CommandOptionCopyWith<CommandOption> get copyWith => _$CommandOptionCopyWithImpl<CommandOption>(
    this as CommandOption,
    _$identity,
  );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CommandOption &&
            (identical(other.command, command) || other.command == command) &&
            (identical(other.blockedReason, blockedReason) || other.blockedReason == blockedReason));
  }

  @override
  int get hashCode => Object.hash(runtimeType, command, blockedReason);

  @override
  String toString() {
    return 'CommandOption(command: $command, blockedReason: $blockedReason)';
  }
}

/// @nodoc
abstract mixin class $CommandOptionCopyWith<$Res> {
  factory $CommandOptionCopyWith(
    CommandOption value,
    $Res Function(CommandOption) _then,
  ) = _$CommandOptionCopyWithImpl;
  @useResult
  $Res call({Command command, CommandBlockedReason? blockedReason});
}

/// @nodoc
class _$CommandOptionCopyWithImpl<$Res> implements $CommandOptionCopyWith<$Res> {
  _$CommandOptionCopyWithImpl(this._self, this._then);

  final CommandOption _self;
  final $Res Function(CommandOption) _then;

  /// Create a copy of CommandOption
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? command = null, Object? blockedReason = freezed}) {
    return _then(
      CommandOption(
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
