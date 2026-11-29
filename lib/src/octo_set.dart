import 'package:material_ui/material_ui.dart';
import 'package:octo_image/octo_image.dart';
import 'package:octo_image/src/errors.dart';
import 'package:octo_image/src/image_transformers.dart';
import 'package:octo_image/src/placeholders.dart';
import 'package:octo_image/src/progress_indicators.dart';
import 'package:piliplus_share/image_layout/image_layout.dart';

/// OctoSets are predefined combinations of a [OctoPlaceholderBuilder],
/// [PImageProgressBuilder], [OctoImageBuilder] and/or [PImageProgressBuilder].
/// All sets have at least a placeholder or progress indicator and
/// an error builder.
///
/// For example:
///     OctoImage.fromSet(
///      image: NetworkImage('https://dummyimage.com/600x400/000/fff'),
///      octoSet: OctoSet.simple(),
///    );
class OctoSet {
  /// Optional builder to further customize the display of the image.
  final OctoImageBuilder? imageBuilder;

  /// Widget displayed while the target [imageUrl] is loading.
  final OctoPlaceholderBuilder? placeholderBuilder;

  /// Widget displayed while the target [imageUrl] is loading.
  final PImageProgressBuilder? progressIndicatorBuilder;

  /// Widget displayed while the target [imageUrl] failed loading.
  final ImageErrorWidgetBuilder? errorBuilder;

  OctoSet({
    this.imageBuilder,
    this.placeholderBuilder,
    this.progressIndicatorBuilder,
    this.errorBuilder,
  }) : assert(placeholderBuilder != null || progressIndicatorBuilder != null);

  /// Simple set to show [OctoPlaceholder.circularProgressIndicator] as
  /// placeholder and [OctoError.icon] as error.
  factory OctoSet.circleAvatar({
    required Color backgroundColor,
    required Widget text,
  }) {
    return OctoSet(
      placeholderBuilder: OctoPlaceholder.circleAvatar(
        backgroundColor: backgroundColor,
        text: text,
      ),
      imageBuilder: OctoImageTransformer.circleAvatar(),
      errorBuilder: OctoError.circleAvatar(
        backgroundColor: backgroundColor,
        text: text,
      ),
    );
  }

  /// Simple set to show [OctoPlaceholder.circularProgressIndicator] as
  /// placeholder and [OctoError.icon] as error.
  factory OctoSet.circularIndicatorAndIcon({bool showProgress = false}) {
    return OctoSet(
      placeholderBuilder: showProgress
          ? null
          : OctoPlaceholder.circularProgressIndicator(),
      progressIndicatorBuilder: showProgress
          ? OctoProgressIndicator.circularProgressIndicator()
          : null,
      errorBuilder: OctoError.icon(),
    );
  }
}
