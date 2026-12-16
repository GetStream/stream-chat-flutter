import 'package:meta/meta.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

/// The path of a file named [name] in the app's temporary directory.
@internal
Future<String> temporaryFilePath(String name) async {
  final directory = await getTemporaryDirectory();
  return p.join(directory.path, name);
}
