import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:flutter/scheduler.dart' show SchedulerBinding;
import 'package:flutter/widgets.dart' hide Image;
import 'package:piliplus_share/image_layout/fade_image_layout.dart';
import 'package:piliplus_share/resize_image/image.dart';
import 'package:piliplus_share/resize_image/resize_image_mixin.dart';

part 'image_mixin.dart';

enum _PlaceholderType { none, static }

typedef OctoImageBuilder = Widget Function(BuildContext context, Widget child);
typedef OctoPlaceholderBuilder = Widget? Function(BuildContext context);
typedef OctoImageFrameBuilder =
    Widget Function(
      BuildContext context,
      Widget child,
      int? frame,
      bool wasSynchronouslyLoaded,
    );

class OctoImage extends ResizedImage {
  final OctoImageBuilder? imageBuilder;

  final OctoPlaceholderBuilder? placeholderBuilder;

  final Curve fadeOutCurve;

  final Duration fadeInDuration;

  final Curve fadeInCurve;

  const OctoImage({
    super.key,
    required super.image,
    super.semanticLabel,
    super.excludeFromSemantics,
    super.width,
    super.height,
    super.color,
    super.opacity,
    super.colorBlendMode,
    super.fit,
    super.alignment,
    super.repeat,
    super.centerSlice,
    super.matchTextDirection,
    super.gaplessPlayback,
    super.isAntiAlias,
    super.filterQuality,
    super.isPaused,
    this.imageBuilder,
    this.placeholderBuilder,
    super.errorBuilder,
    Duration? fadeOutDuration,
    Curve? fadeOutCurve,
    Duration? fadeInDuration,
    Curve? fadeInCurve,
    Duration? placeholderFadeInDuration,
    super.isCacheWidth,
  }) : fadeOutCurve = fadeOutCurve ?? Curves.easeOut,
       fadeInDuration = fadeInDuration ?? const Duration(milliseconds: 120),
       fadeInCurve = fadeInCurve ?? Curves.easeIn;

  @override
  State<OctoImage> createState() => _OctoImageState();
}

class _OctoImageState extends State<OctoImage>
    with
        WidgetsBindingObserver,
        ResizedImageMixin<OctoImage>,
        _ImageMixin<OctoImage>,
        SingleTickerProviderStateMixin {
  @override
  void initState() {
    super.initState();
    switch (_definePlaceholderType()) {
      case _PlaceholderType.none:
        _frameBuilder = _imageBuilder;
      case _PlaceholderType.static:
        _frameBuilder = _placeholderBuilder;
    }
  }

  @override
  Widget build(BuildContext context) {
    return resizedImageWrapper(child: super.build(context));
  }

  AnimationController? _controller;
  AnimationController get controller => _controller ??= AnimationController(
    vsync: this,
    duration: widget.fadeInDuration,
  );

  @override
  void dispose() {
    _controller?.dispose();
    _controller = null;
    super.dispose();
  }

  FadeImageLayout _imageBuilder(
    BuildContext context,
    Widget image,
    int? frame,
    bool wasSynchronouslyLoaded,
  ) {
    return FadeImageLayout(image: _image(context, image));
  }

  Widget _placeholderBuilder(
    BuildContext context,
    Widget image,
    int? frame,
    bool wasSynchronouslyLoaded,
  ) {
    if (widget.gaplessPlayback) {
      if (_isLoaded) {
        return FadeImageLayout(image: _image(context, image));
      }
      _isLoaded = frame != null;
    }
    if (frame == null) {
      return FadeImageLayout(placeholder: _placeholder(context));
    }
    if (wasSynchronouslyLoaded) {
      return FadeImageLayout(image: _image(context, image));
    }
    if (widget.fadeInDuration == .zero) {
      return FadeImageLayout(image: _image(context, image));
    }
    return FadeImageLayout(
      controller: controller,
      image: _image(context, image),
      placeholder: _placeholder(context),
    );
  }

  bool _isLoaded = false;

  @override
  void didUpdateWidget(OctoImage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.image != oldWidget.image) {
      _isLoaded = false;
    }
  }

  Widget _image(BuildContext context, Widget image) {
    return widget.imageBuilder?.call(context, image) ?? image;
  }

  Widget? _placeholder(BuildContext context) {
    return widget.placeholderBuilder?.call(context);
  }

  _PlaceholderType _definePlaceholderType() {
    if (widget.placeholderBuilder != null) {
      return _PlaceholderType.static;
    }
    return _PlaceholderType.none;
  }

  @override
  void onResolveImage() {
    _resolveImage();
    _listenToStream();
  }
}
