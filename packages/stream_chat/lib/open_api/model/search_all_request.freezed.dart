// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'search_all_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SearchAllRequest {
  List<String>? get entities;
  int? get limit;
  Map<String, String>? get next;
  String? get query;

  /// Create a copy of SearchAllRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SearchAllRequestCopyWith<SearchAllRequest> get copyWith => _$SearchAllRequestCopyWithImpl<SearchAllRequest>(
    this as SearchAllRequest,
    _$identity,
  );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SearchAllRequest &&
            const DeepCollectionEquality().equals(other.entities, entities) &&
            (identical(other.limit, limit) || other.limit == limit) &&
            const DeepCollectionEquality().equals(other.next, next) &&
            (identical(other.query, query) || other.query == query));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(entities),
    limit,
    const DeepCollectionEquality().hash(next),
    query,
  );

  @override
  String toString() {
    return 'SearchAllRequest(entities: $entities, limit: $limit, next: $next, query: $query)';
  }
}

/// @nodoc
abstract mixin class $SearchAllRequestCopyWith<$Res> {
  factory $SearchAllRequestCopyWith(
    SearchAllRequest value,
    $Res Function(SearchAllRequest) _then,
  ) = _$SearchAllRequestCopyWithImpl;
  @useResult
  $Res call({
    List<String>? entities,
    int? limit,
    Map<String, String>? next,
    String? query,
  });
}

/// @nodoc
class _$SearchAllRequestCopyWithImpl<$Res> implements $SearchAllRequestCopyWith<$Res> {
  _$SearchAllRequestCopyWithImpl(this._self, this._then);

  final SearchAllRequest _self;
  final $Res Function(SearchAllRequest) _then;

  /// Create a copy of SearchAllRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? entities = freezed,
    Object? limit = freezed,
    Object? next = freezed,
    Object? query = freezed,
  }) {
    return _then(
      SearchAllRequest(
        entities: freezed == entities
            ? _self.entities
            : entities // ignore: cast_nullable_to_non_nullable
                  as List<String>?,
        limit: freezed == limit
            ? _self.limit
            : limit // ignore: cast_nullable_to_non_nullable
                  as int?,
        next: freezed == next
            ? _self.next
            : next // ignore: cast_nullable_to_non_nullable
                  as Map<String, String>?,
        query: freezed == query
            ? _self.query
            : query // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}
