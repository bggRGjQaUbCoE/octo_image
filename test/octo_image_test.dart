import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:octo_image/octo_image.dart';
import 'package:piliplus_share/image_layout/image_layout.dart';

import 'helpers/mock_image_provider.dart';

void main() {
  testWidgets('errorBuilder called when image fails', (tester) async {
    // Create the widget by telling the tester to build it.
    var thrown = false;
    await tester.pumpWidget(
      MyWidget(useCase: TestUseCase.loadAndFail, onError: () => thrown = true),
    );
    await tester.pumpAndSettle();
    await tester.pumpAndSettle();
    expect(thrown, isTrue);
  });

  testWidgets("errorBuilder doesn't call when image doesn't fail", (
    tester,
  ) async {
    // Create the widget by telling the tester to build it.
    var thrown = false;
    await tester.pumpWidget(
      MyWidget(
        useCase: TestUseCase.loadAndSuccess,
        onError: () => thrown = true,
      ),
    );
    await tester.pumpAndSettle();
    await tester.pumpAndSettle();
    expect(thrown, isFalse);
  });

  testWidgets('placeholder called when fail', (tester) async {
    // Create the widget by telling the tester to build it.
    var placeholderShown = false;
    var thrown = false;
    await tester.pumpWidget(
      MyWidget(
        useCase: TestUseCase.loadAndFail,
        onPlaceHolder: () => placeholderShown = true,
        onError: () => thrown = true,
      ),
    );
    await tester.pumpAndSettle();
    await tester.pumpAndSettle();
    expect(thrown, isTrue);
    expect(placeholderShown, isTrue);
  });

  testWidgets('placeholder called when success', (tester) async {
    // Create the widget by telling the tester to build it.
    var placeholderShown = false;
    var thrown = false;
    await tester.pumpWidget(
      MyWidget(
        useCase: TestUseCase.loadAndSuccess,
        onPlaceHolder: () => placeholderShown = true,
        onError: () => thrown = true,
      ),
    );
    await tester.pumpAndSettle();
    expect(thrown, isFalse);
    expect(placeholderShown, isTrue);
  });

  testWidgets('placeholder called when success', (tester) async {
    // Create the widget by telling the tester to build it.
    var placeholderShown = false;
    var thrown = false;
    await tester.pumpWidget(
      MyWidget(
        useCase: TestUseCase.loadAndSuccess,
        onPlaceHolder: () => placeholderShown = true,
        onError: () => thrown = true,
      ),
    );
    await tester.pumpAndSettle();
    await tester.pumpAndSettle();
    expect(thrown, isFalse);
    expect(placeholderShown, isTrue);
  });
}

class MyWidget extends StatelessWidget {
  final TestUseCase useCase;
  final OctoPlaceholderBuilder? placeholderBuilder;
  final ImageErrorWidgetBuilder? errorBuilder;

  MyWidget({
    super.key,
    required this.useCase,
    VoidCallback? onPlaceHolder,
    VoidCallback? onError,
  }) : placeholderBuilder = getPlaceholder(onPlaceHolder),
       errorBuilder = getErrorBuilder(onError);

  static PImageProgressBuilder? getProgress(VoidCallback? onProgress) {
    if (onProgress == null) return null;
    return (context, progress) {
      onProgress();
      return const CircularProgressIndicator();
    };
  }

  static OctoPlaceholderBuilder? getPlaceholder(VoidCallback? onPlaceHolder) {
    if (onPlaceHolder == null) return null;
    return (context) {
      onPlaceHolder();
      return const Placeholder();
    };
  }

  static ImageErrorWidgetBuilder? getErrorBuilder(VoidCallback? onError) {
    if (onError == null) return null;
    return (context, error, stacktrace) {
      onError();
      return const Icon(Icons.error);
    };
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      home: Scaffold(
        body: Center(
          child: OctoImage(
            width: 1,
            height: 1,
            image: MockImageProvider(useCase: useCase),
            placeholderBuilder: placeholderBuilder,
            errorBuilder: errorBuilder,
          ),
        ),
      ),
    );
  }
}
