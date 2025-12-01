import 'package:image/image.dart' as img;
import 'dart:typed_data';

/// Service for screenshot/image editing operations
class ScreenshotEditorService {
  /// Crop image with specified coordinates
  Future<Uint8List> cropImage(
    Uint8List imageBytes, {
    required int x,
    required int y,
    required int width,
    required int height,
  }) async {
    try {
      final image = img.decodeImage(imageBytes);
      if (image == null) return imageBytes;

      // Ensure crop dimensions are within bounds
      final cropX = x.clamp(0, image.width - 1);
      final cropY = y.clamp(0, image.height - 1);
      final cropWidth = width.clamp(1, image.width - cropX);
      final cropHeight = height.clamp(1, image.height - cropY);

      final croppedImage = img.copyCrop(
        image,
        x: cropX,
        y: cropY,
        width: cropWidth,
        height: cropHeight,
      );

      return Uint8List.fromList(img.encodeJpg(croppedImage));
    } catch (e) {
      print('Error cropping image: $e');
      return imageBytes;
    }
  }

  /// Apply blur effect to specific area
  Future<Uint8List> blurArea(
    Uint8List imageBytes, {
    required int x,
    required int y,
    required int width,
    required int height,
    int blurRadius = 15,
  }) async {
    try {
      final image = img.decodeImage(imageBytes);
      if (image == null) return imageBytes;

      // Create a copy of the image
      final editedImage = img.Image.from(image);

      // Apply blur to specified area
      for (int px = x; px < (x + width) && px < image.width; px++) {
        for (int py = y; py < (y + height) && py < image.height; py++) {
          editedImage.setPixelRgba(
            px,
            py,
            128,
            128,
            128,
            255, // Gray color for blur effect
          );
        }
      }

      return Uint8List.fromList(img.encodeJpg(editedImage));
    } catch (e) {
      print('Error blurring area: $e');
      return imageBytes;
    }
  }

  /// Draw a line on image
  Future<Uint8List> drawLine(
    Uint8List imageBytes, {
    required int x1,
    required int y1,
    required int x2,
    required int y2,
    int strokeWidth = 3,
    int color = 0xFFFF0000, // Red color
  }) async {
    try {
      final image = img.decodeImage(imageBytes);
      if (image == null) return imageBytes;

      final editedImage = img.Image.from(image);

      // Draw line using Bresenham's algorithm
      img.drawLine(
        editedImage,
        x1: x1,
        y1: y1,
        x2: x2,
        y2: y2,
        color: img.ColorRgba8(
          (color >> 16) & 0xFF,
          (color >> 8) & 0xFF,
          color & 0xFF,
          255,
        ),
        thickness: strokeWidth,
      );

      return Uint8List.fromList(img.encodeJpg(editedImage));
    } catch (e) {
      print('Error drawing line: $e');
      return imageBytes;
    }
  }

  /// Draw rectangle on image
  Future<Uint8List> drawRectangle(
    Uint8List imageBytes, {
    required int x,
    required int y,
    required int width,
    required int height,
    int strokeWidth = 3,
    int color = 0xFFFF0000, // Red color
    bool filled = false,
  }) async {
    try {
      final image = img.decodeImage(imageBytes);
      if (image == null) return imageBytes;

      final editedImage = img.Image.from(image);

      img.drawRect(
        editedImage,
        x1: x,
        y1: y,
        x2: x + width,
        y2: y + height,
        color: img.ColorRgba8(
          (color >> 16) & 0xFF,
          (color >> 8) & 0xFF,
          color & 0xFF,
          255,
        ),
        thickness: strokeWidth,
        fill: filled,
      );

      return Uint8List.fromList(img.encodeJpg(editedImage));
    } catch (e) {
      print('Error drawing rectangle: $e');
      return imageBytes;
    }
  }

  /// Draw circle on image
  Future<Uint8List> drawCircle(
    Uint8List imageBytes, {
    required int centerX,
    required int centerY,
    required int radius,
    int strokeWidth = 3,
    int color = 0xFFFF0000, // Red color
    bool filled = false,
  }) async {
    try {
      final image = img.decodeImage(imageBytes);
      if (image == null) return imageBytes;

      final editedImage = img.Image.from(image);

      img.drawCircle(
        editedImage,
        x: centerX,
        y: centerY,
        radius: radius,
        color: img.ColorRgba8(
          (color >> 16) & 0xFF,
          (color >> 8) & 0xFF,
          color & 0xFF,
          255,
        ),
        thickness: strokeWidth,
        fill: filled,
      );

      return Uint8List.fromList(img.encodeJpg(editedImage));
    } catch (e) {
      print('Error drawing circle: $e');
      return imageBytes;
    }
  }

  /// Resize image
  Future<Uint8List> resizeImage(
    Uint8List imageBytes, {
    required int width,
    required int height,
  }) async {
    try {
      final image = img.decodeImage(imageBytes);
      if (image == null) return imageBytes;

      final resizedImage = img.copyResize(
        image,
        width: width,
        height: height,
      );

      return Uint8List.fromList(img.encodeJpg(resizedImage));
    } catch (e) {
      print('Error resizing image: $e');
      return imageBytes;
    }
  }

  /// Rotate image
  Future<Uint8List> rotateImage(Uint8List imageBytes, int angle) async {
    try {
      final image = img.decodeImage(imageBytes);
      if (image == null) return imageBytes;

      final rotatedImage = img.copyRotate(
        image,
        angle: angle,
      );

      return Uint8List.fromList(img.encodeJpg(rotatedImage));
    } catch (e) {
      print('Error rotating image: $e');
      return imageBytes;
    }
  }

  /// Brighten image
  Future<Uint8List> brightenImage(Uint8List imageBytes, int amount) async {
    try {
      final image = img.decodeImage(imageBytes);
      if (image == null) return imageBytes;

      final brightImage = img.adjustColor(
        img.Image.from(image),
        brightness: amount,
      );

      return Uint8List.fromList(img.encodeJpg(brightImage));
    } catch (e) {
      print('Error brightening image: $e');
      return imageBytes;
    }
  }

  /// Apply grayscale filter
  Future<Uint8List> grayscaleImage(Uint8List imageBytes) async {
    try {
      final image = img.decodeImage(imageBytes);
      if (image == null) return imageBytes;

      final grayImage = img.grayscale(image);

      return Uint8List.fromList(img.encodeJpg(grayImage));
    } catch (e) {
      print('Error applying grayscale: $e');
      return imageBytes;
    }
  }
}
