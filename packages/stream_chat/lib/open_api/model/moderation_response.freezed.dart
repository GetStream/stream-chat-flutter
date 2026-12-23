// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'moderation_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ModerationResponse {
  @override
  bool operator ==(Object other) {
    final _this = this as ModerationResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ModerationResponse &&
            (identical(other.action, _this.action) || other.action == _this.action) &&
            (identical(other.explicit, _this.explicit) || other.explicit == _this.explicit) &&
            (identical(other.spam, _this.spam) || other.spam == _this.spam) &&
            (identical(other.toxic, _this.toxic) || other.toxic == _this.toxic));
  }

  @override
  int get hashCode {
    final _this = this as ModerationResponse;
    return Object.hash(
      runtimeType,
      _this.action,
      _this.explicit,
      _this.spam,
      _this.toxic,
    );
  }

  @override
  String toString() {
    final _this = this as ModerationResponse;
    return 'ModerationResponse(action: ${_this.action}, explicit: ${_this.explicit}, spam: ${_this.spam}, toxic: ${_this.toxic})';
  }
}
