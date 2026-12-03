// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'search_all_users_section.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SearchAllUsersSection {
  SearchAllSectionError? get error;
  String? get next;
  List<FullUserResponse>? get users;
  SearchAllWarning? get warning;

  /// Create a copy of SearchAllUsersSection
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SearchAllUsersSectionCopyWith<SearchAllUsersSection> get copyWith =>
      _$SearchAllUsersSectionCopyWithImpl<SearchAllUsersSection>(
        this as SearchAllUsersSection,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SearchAllUsersSection &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.next, next) || other.next == next) &&
            const DeepCollectionEquality().equals(other.users, users) &&
            (identical(other.warning, warning) || other.warning == warning));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    error,
    next,
    const DeepCollectionEquality().hash(users),
    warning,
  );

  @override
  String toString() {
    return 'SearchAllUsersSection(error: $error, next: $next, users: $users, warning: $warning)';
  }
}

/// @nodoc
abstract mixin class $SearchAllUsersSectionCopyWith<$Res> {
  factory $SearchAllUsersSectionCopyWith(
    SearchAllUsersSection value,
    $Res Function(SearchAllUsersSection) _then,
  ) = _$SearchAllUsersSectionCopyWithImpl;
  @useResult
  $Res call({
    SearchAllSectionError? error,
    String? next,
    List<FullUserResponse>? users,
    SearchAllWarning? warning,
  });
}

/// @nodoc
class _$SearchAllUsersSectionCopyWithImpl<$Res> implements $SearchAllUsersSectionCopyWith<$Res> {
  _$SearchAllUsersSectionCopyWithImpl(this._self, this._then);

  final SearchAllUsersSection _self;
  final $Res Function(SearchAllUsersSection) _then;

  /// Create a copy of SearchAllUsersSection
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? error = freezed,
    Object? next = freezed,
    Object? users = freezed,
    Object? warning = freezed,
  }) {
    return _then(
      SearchAllUsersSection(
        error: freezed == error
            ? _self.error
            : error // ignore: cast_nullable_to_non_nullable
                  as SearchAllSectionError?,
        next: freezed == next
            ? _self.next
            : next // ignore: cast_nullable_to_non_nullable
                  as String?,
        users: freezed == users
            ? _self.users
            : users // ignore: cast_nullable_to_non_nullable
                  as List<FullUserResponse>?,
        warning: freezed == warning
            ? _self.warning
            : warning // ignore: cast_nullable_to_non_nullable
                  as SearchAllWarning?,
      ),
    );
  }
}
