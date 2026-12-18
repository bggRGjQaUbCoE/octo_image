import 'package:material_ui/material_ui.dart';
import 'package:piliplus_share/image_layout/image_layout.dart';

/// Predefined set of [PImageProgressBuilder]s. For example:
///     OctoImage(
///      image: NetworkImage('https://dummyimage.com/600x400/000/fff'),
///      progressIndicatorBuilder:
///          OctoProgressIndicator.circularProgressIndicator(),
///    );
class OctoProgressIndicator {
  /// Default [CircularProgressIndicator] with progress if available.
  static PImageProgressBuilder circularProgressIndicator() {
    return (context, progress) {
      double? value;
      if (progress != null && progress.expectedTotalBytes != null) {
        value = progress.cumulativeBytesLoaded / progress.expectedTotalBytes!;
      }
      return Center(child: CircularProgressIndicator(value: value));
    };
  }
}
