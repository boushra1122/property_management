String? extractCursorString(String? url) {
  if (url == null) return null;
  final uri = Uri.parse(url);
  return uri.queryParameters['cursor'];
}
int? extractCursorInt(String? url) {
  if (url == null) return null;
  final uri = Uri.parse(url);
  final pageStr = uri.queryParameters['page'];
  return int.tryParse(pageStr ?? '') ?? 0;
}