String displayNameFromEmail(String email) {
  final e = email.trim();
  if (e.isEmpty) return 'Guest';
  final local = e.split('@').first;
  final cleaned = local.replaceAll(RegExp(r'[._\-]+'), ' ').trim();
  final parts = cleaned.split(' ').where((s) => s.isNotEmpty).toList();
  final capitalized = parts.map((p) {
    if (p.isEmpty) return p;
    return p[0].toUpperCase() + (p.length > 1 ? p.substring(1) : '');
  }).join(' ');
  return capitalized.isEmpty ? local : capitalized;
}
