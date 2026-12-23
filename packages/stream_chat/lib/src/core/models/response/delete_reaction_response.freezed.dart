// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'delete_reaction_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DeleteReactionResponse {
  /// Create a copy of DeleteReactionResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DeleteReactionResponseCopyWith<DeleteReactionResponse> get copyWith =>
      _$DeleteReactionResponseCopyWithImpl<DeleteReactionResponse>(
        this as DeleteReactionResponse,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as DeleteReactionResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DeleteReactionResponse &&
            (identical(other.duration, _this.duration) || other.duration == _this.duration) &&
            (identical(other.message, _this.message) || other.message == _this.message) &&
            (identical(other.reaction, _this.reaction) || other.reaction == _this.reaction));
  }

  @override
  int get hashCode {
    final _this = this as DeleteReactionResponse;
    return Object.hash(
      runtimeType,
      _this.duration,
      _this.message,
      _this.reaction,
    );
  }

  @override
  String toString() {
    final _this = this as DeleteReactionResponse;
    return 'DeleteReactionResponse(duration: ${_this.duration}, message: ${_this.message}, reaction: ${_this.reaction})';
  }
}

/// @nodoc
abstract mixin class $DeleteReactionResponseCopyWith<$Res> {
  factory $DeleteReactionResponseCopyWith(
    DeleteReactionResponse value,
    $Res Function(DeleteReactionResponse) _then,
  ) = _$DeleteReactionResponseCopyWithImpl;
  @useResult
  $Res call({String duration, Message message, Reaction reaction});

  $ReactionCopyWith<$Res> get reaction;
}

/// @nodoc
class _$DeleteReactionResponseCopyWithImpl<$Res> implements $DeleteReactionResponseCopyWith<$Res> {
  _$DeleteReactionResponseCopyWithImpl(this._self, this._then);

  final DeleteReactionResponse _self;
  final $Res Function(DeleteReactionResponse) _then;

  /// Create a copy of DeleteReactionResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? duration = null,
    Object? message = null,
    Object? reaction = null,
  }) {
    return _then(
      DeleteReactionResponse(
        duration: null == duration
            ? _self.duration
            : duration // ignore: cast_nullable_to_non_nullable
                  as String,
        message: null == message
            ? _self.message
            : message // ignore: cast_nullable_to_non_nullable
                  as Message,
        reaction: null == reaction
            ? _self.reaction
            : reaction // ignore: cast_nullable_to_non_nullable
                  as Reaction,
      ),
    );
  }

  /// Create a copy of DeleteReactionResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ReactionCopyWith<$Res> get reaction {
    return $ReactionCopyWith<$Res>(_self.reaction, (value) {
      return _then(_self.copyWith(reaction: value));
    });
  }
}
