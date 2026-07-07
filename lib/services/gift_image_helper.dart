import 'dart:convert';
import 'dart:io';

Future<String?> imageFileToBase64(String path) async {
  final file = File(path);
  if (!await file.exists()) return null;

  final bytes = await file.readAsBytes();
  final ext = path.split('.').last.toLowerCase();
  final mime = switch (ext) {
    'png' => 'image/png',
    'webp' => 'image/webp',
    'gif' => 'image/gif',
    _ => 'image/jpeg',
  };

  return 'data:$mime;base64,${base64Encode(bytes)}';
}
