// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'search_all_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SearchAllRequest {
  @override
  bool operator ==(Object other) {
    final _this = this as SearchAllRequest;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SearchAllRequest &&
            (identical(
                  other.channelsMatchMemberNames,
                  _this.channelsMatchMemberNames,
                ) ||
                other.channelsMatchMemberNames == _this.channelsMatchMemberNames) &&
            const DeepCollectionEquality().equals(
              other.entities,
              _this.entities,
            ) &&
            (identical(other.limit, _this.limit) || other.limit == _this.limit) &&
            (identical(
                  other.messagesIncludeMembers,
                  _this.messagesIncludeMembers,
                ) ||
                other.messagesIncludeMembers == _this.messagesIncludeMembers) &&
            const DeepCollectionEquality().equals(other.next, _this.next) &&
            (identical(other.query, _this.query) || other.query == _this.query));
  }

  @override
  int get hashCode {
    final _this = this as SearchAllRequest;
    return Object.hash(
      runtimeType,
      _this.channelsMatchMemberNames,
      const DeepCollectionEquality().hash(_this.entities),
      _this.limit,
      _this.messagesIncludeMembers,
      const DeepCollectionEquality().hash(_this.next),
      _this.query,
    );
  }

  @override
  String toString() {
    final _this = this as SearchAllRequest;
    return 'SearchAllRequest(channelsMatchMemberNames: ${_this.channelsMatchMemberNames}, entities: ${_this.entities}, limit: ${_this.limit}, messagesIncludeMembers: ${_this.messagesIncludeMembers}, next: ${_this.next}, query: ${_this.query})';
  }
}
