import 'dart:io';
import 'dart:isolate';
import 'package:image/image.dart' as img;

/// Dart implementation of grayImage that converts the input image to grayscale
/// and writes the result to [dst].
void grayImage({required String src, required String dst}) {
  final imageFile = File(src);
  final decoded = img.decodeImage(imageFile.readAsBytesSync());
  if (decoded == null) {
    throw Exception('Không đọc được ảnh nguồn');
  }
  final image = decoded;
  final grayImage = img.Image(
    width: image.width,
    height: image.height,
    numChannels: 1,
  );
  for (int y = 0; y < image.height; y++) {
    for (int x = 0; x < image.width; x++) {
      final pixel = image.getPixel(x, y);
      final r = pixel.r;
      final g = pixel.g;
      final b = pixel.b;
      final luma = (0.299 * r + 0.587 * g + 0.114 * b).round();
      grayImage.setPixel(x, y, img.ColorInt8.rgba(luma, luma, luma, 255));
    }
  }
  File(dst).writeAsBytesSync(img.encodePng(grayImage));
}

/// Run grayImage on a background isolate to avoid blocking the UI.
Future<void> grayImageIsolate({
  required String src,
  required String dst,
}) async {
  await Isolate.run(() {
    grayImage(src: src, dst: dst);
  });
}
