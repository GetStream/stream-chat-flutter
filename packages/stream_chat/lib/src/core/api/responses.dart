import 'package:json_annotation/json_annotation.dart';

part 'responses.g.dart';

class _BaseResponse {
  String? duration;
}

/// The error payload the API returns on a failed request.
@JsonSerializable()
class ErrorResponse extends _BaseResponse {
  /// The error code identifying why the request failed.
  int? code;

  /// The message associated to the error code
  String? message;

  /// The HTTP status of the failed request.
  @JsonKey(name: 'StatusCode')
  int? statusCode;

  /// A detailed message about the error
  String? moreInfo;

  /// Create a new instance from a json
  static ErrorResponse fromJson(Map<String, dynamic> json) => _$ErrorResponseFromJson(json);

  /// Serialize to json
  Map<String, dynamic> toJson() => _$ErrorResponseToJson(this);

  @override
  String toString() =>
      'ErrorResponse(code: $code, '
      'message: $message, '
      'statusCode: $statusCode, '
      'moreInfo: $moreInfo)';
}

/// Model response for empty responses
@JsonSerializable(createToJson: false)
class EmptyResponse extends _BaseResponse {
  /// Create a new instance from a json
  static EmptyResponse fromJson(Map<String, dynamic> json) => _$EmptyResponseFromJson(json);
}
