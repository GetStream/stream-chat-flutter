import 'package:material_ui/material_ui.dart';

import '../../stream_chat_flutter.dart';
import 'empty_widget.dart';

/// {@template streamConnectionStatusBuilder}
/// A widget that builds itself based on the latest snapshot of interaction with
/// a [Stream] of type [ConnectionStatus].
///
/// The widget will use the closest [StreamChatClient.connectionStatusStream]
/// in case no stream is provided.
/// {@endtemplate}
class StreamConnectionStatusBuilder extends StatelessWidget {
  /// {@macro streamConnectionStatusBuilder}
  const StreamConnectionStatusBuilder({
    super.key,
    required this.statusBuilder,
    this.connectionStatusStream,
    this.errorBuilder,
    this.loadingBuilder,
  });

  /// The asynchronous computation to which this builder is currently connected.
  final Stream<ConnectionStatus>? connectionStatusStream;

  /// The builder that will be used in case of error
  final Widget Function(BuildContext context, Object? error)? errorBuilder;

  /// The builder that will be used in case of loading
  final WidgetBuilder? loadingBuilder;

  /// The builder that will be used in case of data
  final Widget Function(BuildContext context, ConnectionStatus status) statusBuilder;

  @override
  Widget build(BuildContext context) {
    final stream = connectionStatusStream ?? StreamChat.of(context).client.connectionStatusStream;
    final client = StreamChat.of(context).client;
    return BetterStreamBuilder<ConnectionStatus>(
      initialData: client.connectionStatus,
      stream: stream,
      noDataBuilder: loadingBuilder,
      errorBuilder: (context, error) {
        if (errorBuilder != null) {
          return errorBuilder!(context, error);
        }
        return const Empty();
      },
      builder: statusBuilder,
    );
  }
}
