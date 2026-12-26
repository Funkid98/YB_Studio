import 'dart:js_interop';
import 'dart:ui_web' as ui_web;
import 'package:flutter/widgets.dart';
import 'package:web/web.dart' as web;

int _videoViewCounter = 0;

Widget buildWebVideoElement({
  required String videoUrl,
  required String posterAsset,
  required bool autoPlay,
}) {
  return _WebVideoView(
    key: ValueKey(videoUrl),
    videoUrl: videoUrl,
    posterAsset: posterAsset,
    autoPlay: autoPlay,
  );
}

class _WebVideoView extends StatefulWidget {
  final String videoUrl;
  final String posterAsset;
  final bool autoPlay;

  const _WebVideoView({
    super.key,
    required this.videoUrl,
    required this.posterAsset,
    required this.autoPlay,
  });

  @override
  State<_WebVideoView> createState() => _WebVideoViewState();
}

class _WebVideoViewState extends State<_WebVideoView> {
  late final String _viewType;
  web.HTMLVideoElement? _videoEl;

  @override
  void initState() {
    super.initState();
    _videoViewCounter++;
    _viewType = 'yb-video-player-$_videoViewCounter';

    ui_web.platformViewRegistry.registerViewFactory(_viewType, (int viewId) {
      final video = web.document.createElement('video') as web.HTMLVideoElement;
      video.src = widget.videoUrl;
      video.poster = widget.posterAsset;
      video.controls = true;
      video.playsInline = true;
      video.preload = 'metadata';
      video.autoplay = widget.autoPlay;

      // Disable download button, Picture-in-Picture, right-click save & drag
      video.setAttribute('controlsList', 'nodownload noplaybackrate');
      video.setAttribute('disablePictureInPicture', 'true');
      video.setAttribute('disableRemotePlayback', 'true');
      video.setAttribute('oncontextmenu', 'return false;');
      video.draggable = false;

      video.addEventListener(
        'contextmenu',
        ((web.Event e) {
          e.preventDefault();
          e.stopPropagation();
        }).toJS,
      );
      video.addEventListener(
        'dragstart',
        ((web.Event e) {
          e.preventDefault();
        }).toJS,
      );

      video.style
        ..width = '100%'
        ..height = '100%'
        ..objectFit = 'contain'
        ..backgroundColor = '#141417'
        ..display = 'block'
        ..outline = 'none'
        ..userSelect = 'none';
      _videoEl = video;
      return video;
    });
  }

  @override
  void dispose() {
    try {
      _videoEl?.pause();
      _videoEl?.src = '';
      _videoEl?.load();
    } catch (_) {}
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return HtmlElementView(viewType: _viewType);
  }
}
