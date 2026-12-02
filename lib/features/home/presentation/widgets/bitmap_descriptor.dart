import 'dart:async';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class _BitmapDescriptorCache {
  static final Map<String, BitmapDescriptor> _cache = <String, BitmapDescriptor>{};
  static final Map<String, DateTime> _cacheTimestamps = <String, DateTime>{};

  static const Duration _cacheExpiry = Duration(minutes: 5);

  static String _generateKey(Widget widget, Size? logicalSize, Size? imageSize) {
    return '${widget.hashCode}_${logicalSize?.hashCode}_${imageSize?.hashCode}';
  }

  static BitmapDescriptor? get(String key) {
    if (_cacheTimestamps[key] != null &&
        DateTime.now().difference(_cacheTimestamps[key]!) > _cacheExpiry) {
      _cache.remove(key);
      _cacheTimestamps.remove(key);
      return null;
    }
    return _cache[key];
  }

  static void put(String key, BitmapDescriptor descriptor) {
    _cache[key] = descriptor;
    _cacheTimestamps[key] = DateTime.now();
  }
}

extension ToBitDescription on Widget {
  Future<BitmapDescriptor> toBitmapDescriptor({
    Size? logicalSize,
    Size? imageSize,
    Duration waitToRender = const Duration(milliseconds: 300),
    TextDirection textDirection = TextDirection.ltr,
  }) async {
    // Generate a cache key for this widget configuration
    final cacheKey = _BitmapDescriptorCache._generateKey(this, logicalSize, imageSize);

    // Try to get from cache first
    BitmapDescriptor? cached = _BitmapDescriptorCache.get(cacheKey);
    if (cached != null) {
      return cached;
    }

    final widget = RepaintBoundary(
      child: MediaQuery(
        data: const MediaQueryData(),
        child: Directionality(textDirection: textDirection, child: this),
      ),
    );
    final pngBytes = await createImageFromWidget(
      widget,
      waitToRender: waitToRender,
      logicalSize: logicalSize,
      imageSize: imageSize,
    );
    final descriptor = BitmapDescriptor.bytes(pngBytes);

    // Cache the result
    _BitmapDescriptorCache.put(cacheKey, descriptor);

    return descriptor;
  }
}

Future<Uint8List> createImageFromWidget(
  Widget widget, {
  Size? logicalSize,
  required Duration waitToRender,
  Size? imageSize,
}) async {
  final RenderRepaintBoundary repaintBoundary = RenderRepaintBoundary();
  final view = ui.PlatformDispatcher.instance.views.first;
  logicalSize ??= view.physicalSize / view.devicePixelRatio;
  imageSize ??= view.physicalSize;

  final RenderView renderView = RenderView(
    view: view,
    child: RenderPositionedBox(
      alignment: Alignment.center,
      child: repaintBoundary,
    ),
    configuration: ViewConfiguration(
      physicalConstraints: BoxConstraints(
        minWidth: logicalSize.width,
        minHeight: logicalSize.height,
      ),
      logicalConstraints: BoxConstraints(
        minWidth: logicalSize.width,
        minHeight: logicalSize.height,
      ),
      devicePixelRatio: 1.0,
    ),
  );

  final PipelineOwner pipelineOwner = PipelineOwner();
  final BuildOwner buildOwner = BuildOwner(focusManager: FocusManager());

  pipelineOwner.rootNode = renderView;
  renderView.prepareInitialFrame();

  final RenderObjectToWidgetElement<RenderBox> rootElement =
      RenderObjectToWidgetAdapter<RenderBox>(
    container: repaintBoundary,
    child: widget,
  ).attachToRenderTree(buildOwner);

  buildOwner.buildScope(rootElement);

  await Future.delayed(waitToRender);

  buildOwner.buildScope(rootElement);
  buildOwner.finalizeTree();

  pipelineOwner.flushLayout();
  pipelineOwner.flushCompositingBits();
  pipelineOwner.flushPaint();

  final ui.Image image = await repaintBoundary.toImage(
      pixelRatio: imageSize.width / logicalSize.width);
  final ByteData? byteData =
      await image.toByteData(format: ui.ImageByteFormat.png);

  return byteData!.buffer.asUint8List();
}
