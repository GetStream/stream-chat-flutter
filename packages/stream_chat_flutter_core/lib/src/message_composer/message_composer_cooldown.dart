import 'dart:async';

import 'package:flutter/foundation.dart' show ValueNotifier;
import 'package:meta/meta.dart';
import 'package:stream_chat/stream_chat.dart';

import '../paged_value_notifier.dart' show DisposeAwareValueNotifier;
import 'message_composer_capabilities.dart';

/// The wait before slow mode lets the current user send again.
///
/// It counts down every second, and is [Duration.zero] before [start] and when
/// there is none.
@internal
class ComposerCooldown extends ValueNotifier<Duration> with DisposeAwareValueNotifier<Duration> {
  /// Creates the cooldown of [channel], read again when [capabilities] change.
  ComposerCooldown(
    this.channel,
    this.capabilities,
  ) : super(Duration.zero);

  /// The channel whose slow mode is followed.
  final Channel channel;

  /// The capabilities whose changes, such as to slow mode, change the wait.
  final ComposerCapabilities capabilities;

  StreamSubscription<DateTime?>? _lastSentAtSubscription;

  /// Follows the channel, which must exist. A second call does nothing.
  void start() {
    if (channel.state == null || _lastSentAtSubscription != null) return;
    final lastSentAt = channel.currentUserLastMessageAtStream.distinct();
    // The rules changed, or the user sent a message.
    capabilities.addListener(_refresh);
    _lastSentAtSubscription = lastSentAt.listen((_) => _refresh());
    _refresh();
  }

  Timer? _cooldownTimer;

  // Reads the wait left from the channel now, and ticks while there is one.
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
