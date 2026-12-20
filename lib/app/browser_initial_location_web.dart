import 'package:web/web.dart' as web;

/// Reads the address bar, rather than Uri.base, which follows the HTML base tag.
String? browserInitialLocation() {
  final path = web.window.location.pathname;
  if (path.isEmpty || path == '/') return null;
  return '$path${web.window.location.search}';
}
