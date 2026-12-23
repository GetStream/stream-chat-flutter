// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'attachment_file.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UploadState {
  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is UploadState);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'UploadState()';
  }
}

/// @nodoc
class $UploadStateCopyWith<$Res> {
  $UploadStateCopyWith(UploadState _, $Res Function(UploadState) __);
}

/// @nodoc

class UploadStatePreparing extends UploadState {
  const UploadStatePreparing() : super._();

  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is UploadStatePreparing);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'UploadState.preparing()';
  }
}

/// @nodoc
class $UploadStatePreparingCopyWith<$Res> implements $UploadStateCopyWith<$Res> {
  $UploadStatePreparingCopyWith(
    UploadStatePreparing _,
    $Res Function(UploadStatePreparing) __,
  );
}

/// @nodoc
class _$UploadStatePreparingCopyWithImpl<$Res> implements $UploadStatePreparingCopyWith<$Res> {
  _$UploadStatePreparingCopyWithImpl(this._self, this._then);

  final UploadStatePreparing _self;
  final $Res Function(UploadStatePreparing) _then;
}

/// @nodoc

class UploadStateInProgress extends UploadState {
  const UploadStateInProgress({required this.uploaded, required this.total}) : super._();

  final int uploaded;
  final int total;

  /// Create a copy of UploadState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UploadStateInProgressCopyWith<UploadStateInProgress> get copyWith =>
      _$UploadStateInProgressCopyWithImpl<UploadStateInProgress>(
        this,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UploadStateInProgress &&
            (identical(other.uploaded, uploaded) || other.uploaded == uploaded) &&
            (identical(other.total, total) || other.total == total));
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, uploaded, total);
  }

  @override
  String toString() {
    return 'UploadState.inProgress(uploaded: $uploaded, total: $total)';
  }
}

/// @nodoc
abstract mixin class $UploadStateInProgressCopyWith<$Res> implements $UploadStateCopyWith<$Res> {
  factory $UploadStateInProgressCopyWith(
    UploadStateInProgress value,
    $Res Function(UploadStateInProgress) _then,
  ) = _$UploadStateInProgressCopyWithImpl;
  @useResult
  $Res call({int uploaded, int total});
}

/// @nodoc
class _$UploadStateInProgressCopyWithImpl<$Res> implements $UploadStateInProgressCopyWith<$Res> {
  _$UploadStateInProgressCopyWithImpl(this._self, this._then);

  final UploadStateInProgress _self;
  final $Res Function(UploadStateInProgress) _then;

  /// Create a copy of UploadState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({Object? uploaded = null, Object? total = null}) {
    return _then(
      UploadStateInProgress(
        uploaded: null == uploaded
            ? _self.uploaded
            : uploaded // ignore: cast_nullable_to_non_nullable
                  as int,
        total: null == total
            ? _self.total
            : total // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc

class UploadStateSuccess extends UploadState {
  const UploadStateSuccess() : super._();

  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is UploadStateSuccess);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'UploadState.success()';
  }
}

/// @nodoc
class $UploadStateSuccessCopyWith<$Res> implements $UploadStateCopyWith<$Res> {
  $UploadStateSuccessCopyWith(
    UploadStateSuccess _,
    $Res Function(UploadStateSuccess) __,
  );
}

/// @nodoc
class _$UploadStateSuccessCopyWithImpl<$Res> implements $UploadStateSuccessCopyWith<$Res> {
  _$UploadStateSuccessCopyWithImpl(this._self, this._then);

  final UploadStateSuccess _self;
  final $Res Function(UploadStateSuccess) _then;
}

/// @nodoc

class UploadStateFailed extends UploadState {
  const UploadStateFailed({required this.error}) : super._();

  final String error;

  /// Create a copy of UploadState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UploadStateFailedCopyWith<UploadStateFailed> get copyWith =>
      _$UploadStateFailedCopyWithImpl<UploadStateFailed>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UploadStateFailed &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, error);
  }

  @override
  String toString() {
    return 'UploadState.failed(error: $error)';
  }
}

/// @nodoc
abstract mixin class $UploadStateFailedCopyWith<$Res> implements $UploadStateCopyWith<$Res> {
  factory $UploadStateFailedCopyWith(
    UploadStateFailed value,
    $Res Function(UploadStateFailed) _then,
  ) = _$UploadStateFailedCopyWithImpl;
  @useResult
  $Res call({String error});
}

/// @nodoc
class _$UploadStateFailedCopyWithImpl<$Res> implements $UploadStateFailedCopyWith<$Res> {
  _$UploadStateFailedCopyWithImpl(this._self, this._then);

  final UploadStateFailed _self;
  final $Res Function(UploadStateFailed) _then;

  /// Create a copy of UploadState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({Object? error = null}) {
    return _then(
      UploadStateFailed(
        error: null == error
            ? _self.error
            : error // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}
