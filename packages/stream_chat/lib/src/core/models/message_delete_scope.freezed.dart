// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'message_delete_scope.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MessageDeleteScope {
  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is MessageDeleteScope);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'MessageDeleteScope()';
  }
}

/// @nodoc
class $MessageDeleteScopeCopyWith<$Res> {
  $MessageDeleteScopeCopyWith(
    MessageDeleteScope _,
    $Res Function(MessageDeleteScope) __,
  );
}

/// @nodoc

class DeleteForMe implements MessageDeleteScope {
  const DeleteForMe();

  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is DeleteForMe);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'MessageDeleteScope.deleteForMe()';
  }
}

/// @nodoc
class $DeleteForMeCopyWith<$Res> implements $MessageDeleteScopeCopyWith<$Res> {
  $DeleteForMeCopyWith(DeleteForMe _, $Res Function(DeleteForMe) __);
}

/// @nodoc
class _$DeleteForMeCopyWithImpl<$Res> implements $DeleteForMeCopyWith<$Res> {
  _$DeleteForMeCopyWithImpl(this._self, this._then);

  final DeleteForMe _self;
  final $Res Function(DeleteForMe) _then;
}

/// @nodoc

class DeleteForAll implements MessageDeleteScope {
  const DeleteForAll({this.hard = false});

  @JsonKey()
  final bool hard;

  /// Create a copy of MessageDeleteScope
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DeleteForAllCopyWith<DeleteForAll> get copyWith => _$DeleteForAllCopyWithImpl<DeleteForAll>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DeleteForAll &&
            (identical(other.hard, hard) || other.hard == hard));
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, hard);
  }

  @override
  String toString() {
    return 'MessageDeleteScope.deleteForAll(hard: $hard)';
  }
}

/// @nodoc
abstract mixin class $DeleteForAllCopyWith<$Res> implements $MessageDeleteScopeCopyWith<$Res> {
  factory $DeleteForAllCopyWith(
    DeleteForAll value,
    $Res Function(DeleteForAll) _then,
  ) = _$DeleteForAllCopyWithImpl;
  @useResult
  $Res call({bool hard});
}

/// @nodoc
class _$DeleteForAllCopyWithImpl<$Res> implements $DeleteForAllCopyWith<$Res> {
  _$DeleteForAllCopyWithImpl(this._self, this._then);

  final DeleteForAll _self;
  final $Res Function(DeleteForAll) _then;

  /// Create a copy of MessageDeleteScope
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({Object? hard = null}) {
    return _then(
      DeleteForAll(
        hard: null == hard
            ? _self.hard
            : hard // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}
