import 'dart:js_interop';
import 'dart:ui_web' as ui_web;
import 'package:flutter/widgets.dart';
import 'package:web/web.dart' as web;

@JS('YoussefHero3D.mount')
external bool _mountHero3D(JSString containerId, JSObject options);

@JS('YoussefHero3D.setScroll')
external void _setHero3DScroll(JSString containerId, JSNumber progress);

@JS('YoussefHero3D.setPointer')
external void _setHero3DPointer(JSString containerId, JSNumber nx, JSNumber ny);

@JS('YoussefHero3D.dispose')
external void _disposeHero3D(JSString containerId);

@JS()
@anonymous
extension type _Hero3DOptions._(JSObject _) implements JSObject {
  external factory _Hero3DOptions({bool compact});
}

int _heroViewCounter = 0;

Widget buildHero3DWebView({
  required double scrollProgress,
  required bool compact,
  required double pointerX,
  required double pointerY,
}) {
  return _Hero3DWebView(
    scrollProgress: scrollProgress,
    compact: compact,
    pointerX: pointerX,
    pointerY: pointerY,
  );
}

class _Hero3DWebView extends StatefulWidget {
  final double scrollProgress;
  final bool compact;
  final double pointerX;
  final double pointerY;

  const _Hero3DWebView({
    required this.scrollProgress,
    required this.compact,
    required this.pointerX,
    required this.pointerY,
  });

  @override
  State<_Hero3DWebView> createState() => _Hero3DWebViewState();
}

class _Hero3DWebViewState extends State<_Hero3DWebView> {
  late final String _containerId;
  late final String _viewType;
  bool _mounted = false;
  int _retries = 0;

  @override
  void initState() {
    super.initState();
    _heroViewCounter++;
    _containerId = 'yb-hero-3d-container-$_heroViewCounter';
    _viewType = 'yb-hero-3d-view-$_heroViewCounter';

    ui_web.platformViewRegistry.registerViewFactory(_viewType, (int viewId) {
      final div = web.document.createElement('div') as web.HTMLDivElement;
      div.id = _containerId;
      div.style
        ..position = 'absolute'
        ..inset = '0'
        ..width = '100%'
        ..height = '100%'
        ..overflow = 'hidden'
        ..pointerEvents = 'none';
      return div;
    });

    WidgetsBinding.instance.addPostFrameCallback((_) => _tryMount());
  }

  void _tryMount() {
    if (!mounted || _mounted) return;
    try {
      final ok = _mountHero3D(
        _containerId.toJS,
        _Hero3DOptions(compact: widget.compact),
      );
      if (ok) {
        _mounted = true;
        _setHero3DScroll(_containerId.toJS, widget.scrollProgress.toJS);
        _setHero3DPointer(
          _containerId.toJS,
          widget.pointerX.toJS,
          widget.pointerY.toJS,
        );
        return;
      }
    } catch (_) {
      // Three.js script may still be loading via defer — retry briefly.
    }

    if (_retries < 20) {
      _retries++;
      Future.delayed(const Duration(milliseconds: 220), _tryMount);
    }
  }

  @override
  void didUpdateWidget(covariant _Hero3DWebView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!_mounted) return;
    if (oldWidget.scrollProgress != widget.scrollProgress) {
      try {
        _setHero3DScroll(_containerId.toJS, widget.scrollProgress.toJS);
      } catch (_) {}
    }
    if (oldWidget.pointerX != widget.pointerX ||
        oldWidget.pointerY != widget.pointerY) {
      try {
        _setHero3DPointer(
          _containerId.toJS,
          widget.pointerX.toJS,
          widget.pointerY.toJS,
        );
      } catch (_) {}
    }
  }

  @override
  void dispose() {
    if (_mounted) {
      try {
        _disposeHero3D(_containerId.toJS);
      } catch (_) {}
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: IgnorePointer(
        child: HtmlElementView(viewType: _viewType),
      ),
    );
  }
}
