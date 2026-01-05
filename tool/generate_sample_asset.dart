import 'dart:convert';
import 'dart:io';

void main() async {
  // simple 1x1 PNG (transparent) base64
  const base64Png =
      'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR4nGNgYAAAAAMAAWgmWQ0AAAAASUVORK5CYII=';
  final bytes = base64Decode(base64Png);
  final assetsDir = Directory('assets');
  if (!await assetsDir.exists()) {
    await assetsDir.create(recursive: true);
  }
  final pngFile = File('${assetsDir.path}/1.png');
  await pngFile.writeAsBytes(bytes);
  final jpgFile = File('${assetsDir.path}/1.jpg');
  await jpgFile.writeAsBytes(bytes);
  print('Wrote ${pngFile.path} and ${jpgFile.path}');
}
