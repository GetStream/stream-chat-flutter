// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'hook_events.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$HookEvents {
  String get description;
  String get name;
  List<String> get products;

  /// Create a copy of HookEvents
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $HookEventsCopyWith<HookEvents> get copyWith => _$HookEventsCopyWithImpl<HookEvents>(this as HookEvents, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is HookEvents &&
            (identical(other.description, description) || other.description == description) &&
            (identical(other.name, name) || other.name == name) &&
            const DeepCollectionEquality().equals(other.products, products));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    description,
    name,
    const DeepCollectionEquality().hash(products),
  );

  @override
  String toString() {
    return 'HookEvents(description: $description, name: $name, products: $products)';
  }
}

/// @nodoc
abstract mixin class $HookEventsCopyWith<$Res> {
  factory $HookEventsCopyWith(
    HookEvents value,
    $Res Function(HookEvents) _then,
  ) = _$HookEventsCopyWithImpl;
  @useResult
  $Res call({String description, String name, List<String> products});
}

/// @nodoc
class _$HookEventsCopyWithImpl<$Res> implements $HookEventsCopyWith<$Res> {
  _$HookEventsCopyWithImpl(this._self, this._then);

  final HookEvents _self;
  final $Res Function(HookEvents) _then;

  /// Create a copy of HookEvents
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? description = null,
    Object? name = null,
    Object? products = null,
  }) {
    return _then(
      HookEvents(
        description: null == description
            ? _self.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _self.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        products: null == products
            ? _self.products
            : products // ignore: cast_nullable_to_non_nullable
                  as List<String>,
      ),
    );
  }
}
