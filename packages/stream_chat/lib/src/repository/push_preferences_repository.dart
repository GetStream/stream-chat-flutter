import 'package:stream_core/stream_core.dart' show PatternMatching, Result;

import '../../open_api/api.dart' as api;
import '../core/models/request/push_preference_input.dart';
import '../core/models/response/upsert_push_preferences_response.dart';
import 'mapper/push_preferences_mapper.dart';

/// Repository dedicated to push preference operations.
class PushPreferencesRepository {
  /// Creates a new push preferences repository.
  const PushPreferencesRepository(this._api);

  final api.DefaultApi _api;

  /// Applies every change in [preferences] to the current user's push
  /// preferences.
  ///
  /// Returns the current preferences of the user and of each changed channel.
  Future<Result<UpsertPushPreferencesResponse>> setPushPreferences(
    List<PushPreferenceInput> preferences,
  ) async {
    final result = await _api.updatePushNotificationPreferences(
      upsertPushPreferencesRequest: api.UpsertPushPreferencesRequest(
        preferences: [for (final preference in preferences) preference.toRequest()],
      ),
    );

    return result.map((response) => response.toModel());
  }
}
