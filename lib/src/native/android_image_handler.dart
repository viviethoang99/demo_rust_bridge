import 'package:flutter/services.dart';

class AndroidImageHandler {
  static const MethodChannel _channel = MethodChannel('image_native');

  static Future<Duration> grayImage({
    required String src,
    required String dst,
  }) async {
    final ms = await _channel.invokeMethod<int>('grayImage', {
      'src': src,
      'dst': dst,
    });
    return Duration(milliseconds: (ms ?? 0));
  }
}
