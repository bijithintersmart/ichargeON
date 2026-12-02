// import 'package:flutter/services.dart';
// import 'package:mobile_scanner/mobile_scanner.dart';

// Barcode? findBarcodeAtCenter(
//   BarcodeCapture barcodeCapture,
//   DeviceOrientation orientation,
// ) {
//   final imageSize = _fixPortraitLandscape(barcodeCapture.size, orientation);
//   for (final barcode in barcodeCapture.barcodes) {
//     final corners = _fixCorners(barcode.corners);
//     if (_isPolygonTouchingTheCenter(
//       imageSize: imageSize,
//       polygon: corners,
//     )) {
//       return barcode;
//     }
//   }
//   return null;
// }

// bool _isPolygonTouchingTheCenter({
//   required Size imageSize,
//   required List<Offset> polygon,
// }) {
//   final centerOfCameraOutput = Offset(
//     imageSize.width / 2,
//     imageSize.height / 2,
//   );
//   return _isPointInPolygon(
//     point: centerOfCameraOutput,
//     polygon: polygon,
//   );
// }

// bool _isPointInPolygon({
//   required Offset point,
//   required List<Offset> polygon,
// }) {
//   int i;
//   var j = polygon.length - 1;
//   var inside = false;

//   for (i = 0; i < polygon.length; j = i++) {
//     if (((polygon[i].dy > point.dy) != (polygon[j].dy > point.dy)) &&
//         (point.dx <
//             (polygon[j].dx - polygon[i].dx) *
//                     (point.dy - polygon[i].dy) /
//                     (polygon[j].dy - polygon[i].dy) +
//                 polygon[i].dx)) {
//       inside = !inside;
//     }
//   }

//   return inside;
// }

// Size _fixPortraitLandscape(
//   Size imageSize,
//   DeviceOrientation orientation,
// ) {
//   switch (orientation) {
//     case DeviceOrientation.portraitUp:
//     case DeviceOrientation.portraitDown:
//       return Size(imageSize.shortestSide, imageSize.longestSide);
//     case DeviceOrientation.landscapeLeft:
//     case DeviceOrientation.landscapeRight:
//       return Size(imageSize.longestSide, imageSize.shortestSide);
//   }
// }

// List<Offset> _fixCorners(List<Offset> corners) {
//   final sorted = List<Offset>.from(corners)
//     ..sort((a, b) {
//       var compare = a.dy.compareTo(b.dy);
//       if (compare == 0) {
//         compare = a.dx.compareTo(b.dx);
//       }
//       return compare;
//     });

//   final topLeft = sorted.first;
//   final topRight = sorted[1];
//   final bottomLeft = sorted[2];
//   final bottomRight = sorted.last;

//   return [topLeft, topRight, bottomRight, bottomLeft];
// }
