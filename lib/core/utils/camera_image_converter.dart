import 'dart:typed_data';

import 'package:camera/camera.dart';
import 'package:image/image.dart' as img;

class CameraImageConverter {
  static img.Image? convertYUV420ToImage(CameraImage image) {
    try {
      final int width = image.width;
      final int height = image.height;

      final img.Image rgbImage = img.Image(width: width, height: height);

      final Plane planeY = image.planes[0];
      final Plane planeU = image.planes[1];
      final Plane planeV = image.planes[2];

      final Uint8List bytesY = planeY.bytes;
      final Uint8List bytesU = planeU.bytes;
      final Uint8List bytesV = planeV.bytes;

      final int rowStrideY = planeY.bytesPerRow;
      final int rowStrideU = planeU.bytesPerRow;
      final int pixelStrideU = planeU.bytesPerPixel ?? 1;

      for (int y = 0; y < height; y++) {
        for (int x = 0; x < width; x++) {
          final int uvIndex =
              pixelStrideU * (x ~/ 2) + rowStrideU * (y ~/ 2);
          final int indexY = y * rowStrideY + x;

          final int yp = bytesY[indexY];
          final int up = bytesU[uvIndex];
          final int vp = bytesV[uvIndex];

          int r = (yp + 1.402 * (vp - 128)).round();
          int g = (yp - 0.344136 * (up - 128) - 0.714136 * (vp - 128)).round();
          int b = (yp + 1.772 * (up - 128)).round();

          r = r.clamp(0, 255);
          g = g.clamp(0, 255);
          b = b.clamp(0, 255);

          rgbImage.setPixelRgb(x, y, r, g, b);
        }
      }

      return rgbImage;
    } catch (_) {
      return null;
    }
  }
}