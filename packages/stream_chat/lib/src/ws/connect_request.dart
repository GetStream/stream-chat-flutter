import 'package:stream_core/stream_core.dart'
    show
        AuthType,
        ConnectUserDetailsRequest,
        DeliveryReceiptsRequest,
        PrivacySettingsRequest,
        ReadReceiptsRequest,
        Standard,
        SystemEnvironmentManager,
        TypingIndicatorsRequest,
        UserToken,
        WebSocketOptions,
        WsAuthMessageRequest;

import '../core/models/own_user.dart';
import '../core/models/privacy_settings.dart';

/// Builds the request that opens a Stream Chat WebSocket connection.
///
/// Describes the endpoint to connect to, producing the [WebSocketOptions] a
/// single connection attempt is made with, and the [WsAuthMessageRequest] that
/// authenticates it once the socket is open.
class ConnectRequest {
  /// Creates a [ConnectRequest] against [endpoint].
  const ConnectRequest({
    required this.apiKey,
    required this.endpoint,
    required this.environment,
  });

  /// Creates a [ConnectRequest] against the connect endpoint of an API at
  /// [baseUrl].
  ConnectRequest.forApi(
    String baseUrl, {
    required this.apiKey,
    required this.environment,
  }) : endpoint = endpointFor(baseUrl);

  /// The key identifying the app the connection belongs to.
  final String apiKey;

  /// The address the connection is opened against.
  final String endpoint;

  /// Describes this SDK to the API.
  ///
  /// Read for each attempt, so a connection reflects how the app describes
  /// itself at the time it is opened.
  final SystemEnvironmentManager environment;

  /// The connect endpoint for an API at [baseUrl].
  ///
  /// Uses the same host as the API, over `wss` for an encrypted address and
  /// `ws` for a plain one. Throws a [FormatException] when [baseUrl] is
  /// neither.
  static String endpointFor(String baseUrl) {
    final api = Uri.parse(baseUrl);

    final scheme = switch (api.scheme) {
      'https' || 'wss' => 'wss',
      'http' || 'ws' => 'ws',
      _ => throw FormatException('Not an API address', baseUrl),
    };

    return Uri(
      scheme: scheme,
      host: api.host,
      port: api.hasPort ? api.port : null,
      pathSegments: ['api', 'v2', 'connect'],
    ).toString();
  }

  /// The options that open a connection authenticated with a [token] of its
  /// [UserToken.authType].
  ///
  /// The options never carry the token itself; [authenticate] sends it once the
  /// socket is open.
  WebSocketOptions build({required UserToken token}) {
    return WebSocketOptions(
      url: endpoint,
      queryParameters: {
        'api_key': apiKey,
        'stream-auth-type': token.authType.headerValue,
        'X-Stream-Client': environment.userAgent,
      },
    );
  }

  /// The first message of a connection opened for [user], authenticating it
  /// with [token].
  ///
  /// Set [includeUserDetails] to send the user's full details rather than their
  /// id alone, which creates or updates the user. If [token] is anonymous,
  /// [user] and [includeUserDetails] are not used.
  WsAuthMessageRequest authenticate({
    required OwnUser user,
    required UserToken token,
    bool includeUserDetails = false,
  }) {
    final userDetails = switch (token.authType) {
      AuthType.anonymous => const ConnectUserDetailsRequest(id: _anonymousUserId),
      _ when includeUserDetails => _userDetailsOf(user),
      _ => ConnectUserDetailsRequest(id: user.id),
    };

    return WsAuthMessageRequest(
      products: const ['chat'],
      token: token.rawValue,
      userDetails: userDetails,
    );
  }
}

// The id an anonymous connection presents in place of the anonymous user's own.
const _anonymousUserId = 'anon';

// The full details of [user], which create or update them as the connection
// opens. Custom entries named like one of [OwnUser.topLevelFields] are left
// out.
ConnectUserDetailsRequest _userDetailsOf(OwnUser user) {
  return ConnectUserDetailsRequest(
    id: user.id,
    name: user.name,
    image: user.image,
    language: user.language,
    invisible: user.invisible,
    privacySettings: user.privacySettings?.toRequest(),
    custom: {
      for (final MapEntry(:key, :value) in user.custom.entries)
        if (!OwnUser.topLevelFields.contains(key)) key: value,
    },
  );
}

extension on PrivacySettings {
  PrivacySettingsRequest toRequest() {
    return PrivacySettingsRequest(
      typingIndicators: typingIndicators?.let((it) => TypingIndicatorsRequest(enabled: it.enabled)),
      readReceipts: readReceipts?.let((it) => ReadReceiptsRequest(enabled: it.enabled)),
      deliveryReceipts: deliveryReceipts?.let((it) => DeliveryReceiptsRequest(enabled: it.enabled)),
    );
  }
}
