import 'dart:async';

import 'package:flutter/foundation.dart' show ValueNotifier;
import 'package:meta/meta.dart';
import 'package:stream_chat/stream_chat.dart';

import '../../paged_value_notifier.dart' show DisposeAwareValueNotifier;
import 'composer_capabilities_tracker.dart';

/// The time left before slow mode lets the current user send again.
///
/// It counts down every second, and is [Duration.zero] before [start] is
/// called and when there is no wait.
@internal
class ComposerCooldown extends ValueNotifier<Duration> with DisposeAwareValueNotifier {
  /// Creates the cooldown of [channel], which is read again when
  /// [capabilities] change.
  ComposerCooldown(
    this.channel,
    this.capabilities,
  ) : super(Duration.zero);

  /// The channel whose slow mode is tracked.
  final Channel channel;

  /// The capabilities whose changes (such as to slow mode) change the wait.
  final ComposerCapabilitiesTracker capabilities;

  StreamSubscription<DateTime?>? _lastSentAtSubscription;

  /// Starts tracking the channel's slow mode.
  ///
  /// Does nothing while the channel doesn't exist, or if already started.
  void start() {
    if (channel.state == null || _lastSentAtSubscription != null) return;
    final lastSentAt = channel.currentUserLastMessageAtStream.distinct();
    capabilities.addListener(_refresh);
    _lastSentAtSubscription = lastSentAt.listen((_) => _refresh());
    _refresh();
  }

  Timer? _cooldownTimer;

  // Reads the time left from the channel now, and ticks while there is any.
  void _refresh() {
    if (disposed) return;
    value = Duration(seconds: channel.getRemainingCooldown());
    if (value > Duration.zero) {
      _cooldownTimer ??= Timer.periodic(
        const Duration(seconds: 1),
        (_) => _refresh(),
      );
    } else {
      _cooldownTimer?.cancel();
      _cooldownTimer = null;
    }
  }

  @override
  void dispose() {
    _cooldownTimer?.cancel();
    capabilities.removeListener(_refresh);
    unawaited(_lastSentAtSubscription?.cancel());
    super.dispose();
  }
}
