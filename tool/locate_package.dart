// Prints the root directory of a resolved package (used by build scripts).
//
// Usage: dart run tool/locate_package.dart <package_name>
import 'dart:convert';
import 'dart:io';

void main(List<String> args) {
  if (args.length != 1) {
    stderr.writeln('usage: dart run tool/locate_package.dart <package>');
    exit(64);
  }
  final config = File('.dart_tool/package_config.json');
  final json = jsonDecode(config.readAsStringSync()) as Map<String, dynamic>;
  final packages = (json['packages'] as List).cast<Map<String, dynamic>>();
  final entry = packages.firstWhere(
    (p) => p['name'] == args.single,
    orElse: () => throw StateError('Package ${args.single} not found'),
  );
  final root = Uri.parse(entry['rootUri'] as String);
  final resolved = root.isAbsolute ? root : config.uri.resolveUri(root);
  stdout.write(
    Directory.fromUri(resolved).absolute.path.replaceAll(RegExp(r'/$'), ''),
  );
}
