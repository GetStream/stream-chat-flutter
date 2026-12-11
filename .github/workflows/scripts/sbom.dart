// Writes a CycloneDX 1.6 SBOM for each given pub package: what the package
// ships, which is its `dependencies` (not `dev_dependencies`) with the versions
// resolved now, and the native libraries its Android, iOS and macOS code pulls
// in. Uses only the Dart SDK, and `flutter pub deps` for the resolution.
//
// Usage: dart sbom.dart --output <dir> <package directory>...
// Writes <dir>/<package>-<version>.cdx.json for each package.
import 'dart:convert';
import 'dart:io';
import 'dart:math';

const _sdkPackages = {'Flutter', 'FlutterMacOS', 'FlutterFramework'};

void main(List<String> args) {
  var output = '.';
  final packages = <String>[];
  for (var i = 0; i < args.length; i++) {
    if (args[i] == '--output' && i + 1 < args.length) {
      output = args[++i];
    } else {
      packages.add(args[i]);
    }
  }
  if (packages.isEmpty) {
    stderr.writeln('Usage: dart sbom.dart --output <dir> <package directory>...');
    exit(64);
  }
  Directory(output).createSync(recursive: true);
  for (final package in packages) {
    final (path, count) = _writeSbom(Directory(package).absolute, output);
    stdout.writeln('SBOM with $count components: $path');
  }
}

(String, int) _writeSbom(Directory dir, String output) {
  final name = RegExp(
    r'^name:\s*(\S+)',
    multiLine: true,
  ).firstMatch(File('${dir.path}/pubspec.yaml').readAsStringSync())?.group(1);
  if (name == null) throw StateError('No name in ${dir.path}/pubspec.yaml');

  final result = Process.runSync(
    'flutter',
    ['pub', 'deps', '--json'],
    workingDirectory: dir.path,
    runInShell: Platform.isWindows,
  );
  if (result.exitCode != 0) {
    throw StateError('flutter pub deps failed in ${dir.path}:\n${result.stderr}');
  }
  final stdoutText = result.stdout as String;
  final deps = jsonDecode(stdoutText.substring(stdoutText.indexOf('{'))) as Map<String, dynamic>;
  final packages = {
    for (final p in (deps['packages'] as List).cast<Map<String, dynamic>>()) p['name'] as String: p,
  };
  final sdks = {
    for (final s in (deps['sdks'] as List? ?? []).cast<Map<String, dynamic>>())
      s['name'] as String: s['version'] as String,
  };
  final lock = _readLockfile(dir);
  final root = packages[name] ?? (throw StateError('$name is not in flutter pub deps'));
  final version = root['version'] as String;

  // A workspace package's `dependencies` include its dev dependencies; a
  // resolved dependency's do not.
  List<String> runtimeDependencies(Map<String, dynamic> package) =>
      ((package['kind'] == 'root' ? package['directDependencies'] : package['dependencies']) as List).cast<String>();

  final components = <String, Map<String, dynamic>>{};
  final graph = <String, List<String>>{};
  final refs = <String, String>{};
  String collect(String packageName) {
    if (refs[packageName] case final ref?) return ref;
    final package = packages[packageName]!;
    final component = _pubComponent(package, lock[packageName], sdks);
    final ref = component['bom-ref'] as String;
    refs[packageName] = ref;
    components[ref] = component;
    graph[ref] = [for (final child in runtimeDependencies(package)) collect(child)];
    return ref;
  }

  final rootRef = _pubPurl(name, version, null);
  final direct = [for (final child in runtimeDependencies(root)) collect(child)];
  for (final native in _nativeComponents(dir, packages.keys.toSet())) {
    final ref = native['bom-ref'] as String;
    components[ref] = native;
    graph[ref] = [];
    direct.add(ref);
  }

  final bom = {
    'bomFormat': 'CycloneDX',
    'specVersion': '1.6',
    'serialNumber': 'urn:uuid:${_uuid()}',
    'version': 1,
    'metadata': {
      'timestamp': '${DateTime.now().toUtc().toIso8601String().split('.').first}Z',
      'component': {
        'type': 'library',
        'bom-ref': rootRef,
        'name': name,
        'version': version,
        'purl': rootRef,
      },
      'properties': [
        for (final MapEntry(:key, :value) in sdks.entries)
          {'name': 'getstream:sdk:${key.toLowerCase()}', 'value': value},
      ],
    },
    'components': components.values.toList(),
    'dependencies': [
      {'ref': rootRef, 'dependsOn': direct},
      for (final MapEntry(:key, :value) in graph.entries) {'ref': key, 'dependsOn': value.toSet().toList()},
    ],
  };
  final path = '$output/$name-$version.cdx.json';
  File(path).writeAsStringSync('${const JsonEncoder.withIndent('  ').convert(bom)}\n');
  return (path, components.length);
}

Map<String, dynamic> _pubComponent(
  Map<String, dynamic> package,
  Map<String, String>? lock,
  Map<String, String> sdks,
) {
  final name = package['name'] as String;
  final source = package['source'] as String;
  if (source == 'sdk') {
    // flutter, sky_engine and the like come with the Flutter SDK, not from pub.
    final version = sdks['Flutter'] ?? package['version'] as String;
    return {
      'type': 'framework',
      'bom-ref': 'flutter-sdk:$name@$version',
      'name': name,
      'version': version,
      'properties': [
        {'name': 'getstream:source', 'value': 'flutter-sdk'},
      ],
    };
  }
  if (source == 'git') {
    final url = lock?['url'];
    final revision = lock?['resolved-ref'] ?? package['version'] as String;
    return {
      'type': 'library',
      'bom-ref': 'git:$name@$revision',
      'name': name,
      'version': revision,
      if (url != null)
        'externalReferences': [
          {'type': 'vcs', 'url': url},
        ],
      'properties': [
        {'name': 'getstream:source', 'value': 'git'},
      ],
    };
  }
  final version = package['version'] as String;
  final hostedUrl = lock?['url'];
  final purl = _pubPurl(name, version, hostedUrl);
  return {
    'type': 'library',
    'bom-ref': purl,
    'name': name,
    'version': version,
    'purl': purl,
    if (lock?['sha256'] case final sha256?)
      'hashes': [
        {'alg': 'SHA-256', 'content': sha256},
      ],
    // In this repository, released from the same commit.
    if (source == 'root' || source == 'path')
      'properties': [
        {'name': 'getstream:source', 'value': 'workspace'},
      ],
  };
}

String _pubPurl(String name, String version, String? hostedUrl) {
  final repository = hostedUrl == null || hostedUrl == 'https://pub.dev'
      ? ''
      : '?repository_url=${Uri.encodeComponent(hostedUrl)}';
  return 'pkg:pub/$name@${Uri.encodeComponent(version)}$repository';
}

// The nearest pubspec.lock: the package's own, or its workspace's.
Map<String, Map<String, String>> _readLockfile(Directory dir) {
  for (Directory? d = dir; d != null; d = d.parent.path == d.path ? null : d.parent) {
    final file = File('${d.path}/pubspec.lock');
    if (!file.existsSync()) continue;
    final entries = <String, Map<String, String>>{};
    Map<String, String>? current;
    for (final line in file.readAsLinesSync()) {
      if (RegExp(r'^  (\S+):$').firstMatch(line) case final m?) {
        current = entries[m.group(1)!] = {};
      } else if (RegExp(r'^ {4,6}(url|sha256|resolved-ref): "?([^"]*)"?$').firstMatch(line) case final m?) {
        current?[m.group(1)!] = m.group(2)!;
      } else if (!line.startsWith('  ')) {
        current = null;
      }
    }
    return entries;
  }
  return {};
}

// Libraries that the package's own Android, iOS, macOS and desktop code pulls
// in. Only versions written in the package are known: a range in a podspec or
// Package.swift is resolved by the app, so it is recorded as a range.
List<Map<String, dynamic>> _nativeComponents(Directory dir, Set<String> pubPackages) {
  final found = <String, Map<String, dynamic>>{};
  final platforms = <String, Set<String>>{};
  void component(String purl, String name, String? version, String platform, {String? range}) {
    (platforms[purl] ??= {}).add(platform);
    found[purl] = {
      'type': 'library',
      'bom-ref': purl,
      'name': name,
      'version': ?version,
      'purl': purl,
      'properties': [
        {'name': 'getstream:native', 'value': platforms[purl]!.join(', ')},
        if (range != null) {'name': 'getstream:version-range', 'value': range},
      ],
    };
  }

  for (final file in ['android/build.gradle', 'android/build.gradle.kts']) {
    final gradle = File('${dir.path}/$file');
    if (!gradle.existsSync()) continue;
    final coordinates = RegExp(
      r'''^\s*(?:implementation|api)\s*\(?\s*["']([^"':\s]+):([^"':\s]+):([^"'\s]+)["']''',
      multiLine: true,
    );
    for (final m in coordinates.allMatches(gradle.readAsStringSync())) {
      final (group, artifact, version) = (m.group(1)!, m.group(2)!, m.group(3)!);
      component('pkg:maven/$group/$artifact@$version', '$group:$artifact', version, 'android');
    }
  }

  for (final platform in ['ios', 'macos']) {
    final platformDir = Directory('${dir.path}/$platform');
    if (!platformDir.existsSync()) continue;
    for (final entity in platformDir.listSync(recursive: true, followLinks: false)) {
      if (entity is! File) continue;
      final fileName = entity.uri.pathSegments.last;
      if (fileName.endsWith('.podspec')) {
        final pods = RegExp(r'''\.dependency\s+['"]([^'"]+)['"](?:\s*,\s*['"]([^'"]+)['"])?''');
        for (final m in pods.allMatches(entity.readAsStringSync())) {
          final pod = m.group(1)!;
          // Flutter itself, or another Flutter plugin, which pub lists.
          if (_sdkPackages.contains(pod) || pubPackages.contains(pod)) continue;
          final requirement = m.group(2);
          final exact = requirement != null && RegExp(r'^=?\s*\d[\w.\-]*$').hasMatch(requirement);
          final version = exact ? requirement.replaceFirst(RegExp(r'^=\s*'), '') : null;
          component(
            'pkg:cocoapods/$pod${version == null ? '' : '@$version'}',
            pod,
            version,
            platform,
            range: exact ? null : requirement ?? 'any',
          );
        }
      } else if (fileName == 'Package.swift') {
        final packages = RegExp(
          r'''\.package\(\s*(?:name:\s*"[^"]*",\s*)?url:\s*"([^"]+)",\s*(exact|from):\s*"([^"]+)"''',
        );
        for (final m in packages.allMatches(entity.readAsStringSync())) {
          final location = m.group(1)!.replaceFirst(RegExp('^https?://'), '').replaceFirst(RegExp(r'\.git$'), '');
          final exact = m.group(2) == 'exact';
          final version = m.group(3)!;
          component(
            'pkg:swift/$location${exact ? '@$version' : ''}',
            location.split('/').last,
            exact ? version : null,
            platform,
            range: exact ? null : 'from: $version',
          );
        }
      }
    }
  }

  // Prebuilt libwebrtc for Windows and Linux, downloaded at build time.
  final libwebrtc = File('${dir.path}/third_party/libwebrtc_version.ini');
  if (libwebrtc.existsSync()) {
    final version = RegExp(
      r'^binary_version\s*=\s*(\S+)',
      multiLine: true,
    ).firstMatch(libwebrtc.readAsStringSync())?.group(1);
    if (version != null) {
      component('pkg:github/webrtc-sdk/libwebrtc@$version', 'libwebrtc', version, 'windows');
      component('pkg:github/webrtc-sdk/libwebrtc@$version', 'libwebrtc', version, 'linux');
    }
  }
  return found.values.toList();
}

String _uuid() {
  final random = Random.secure();
  final bytes = List<int>.generate(16, (_) => random.nextInt(256));
  bytes[6] = (bytes[6] & 0x0f) | 0x40;
  bytes[8] = (bytes[8] & 0x3f) | 0x80;
  final hex = bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join();
  return '${hex.substring(0, 8)}-${hex.substring(8, 12)}-${hex.substring(12, 16)}-'
      '${hex.substring(16, 20)}-${hex.substring(20)}';
}
