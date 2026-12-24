import 'package:flutter_test/flutter_test.dart';
import 'package:layerx/layerx.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('LayerX.dialog builds a standard dialog and returns its result',
      (tester) async {
    Future<bool?>? dialogResult;

    await tester.pumpWidget(
      MaterialApp(
        builder: LayerX.init(),
        home: Scaffold(
          body: Builder(
            builder: (context) => TextButton(
              onPressed: () {
                dialogResult = LayerX.dialog<bool>(
                  title: const Text('Dialog title'),
                  content: const Text('Dialog content'),
                  actionsBuilder: (dialogContext) => [
                    TextButton(
                      onPressed: () =>
                          LayerX.dismiss<bool>(dialogContext, true),
                      child: const Text('Close'),
                    ),
                  ],
                );
              },
              child: const Text('Open'),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();

    expect(find.byType(AlertDialog), findsOneWidget);
    expect(find.text('Dialog title'), findsOneWidget);
    expect(find.text('Dialog content'), findsOneWidget);

    await tester.tap(find.text('Close'));
    await tester.pumpAndSettle();

    expect(find.byType(AlertDialog), findsNothing);
    expect(dialogResult, isNotNull);
    expect(await dialogResult!, isTrue);
  });

  testWidgets('LayerX.dialog supports a custom builder', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        builder: LayerX.init(),
        home: Scaffold(
          body: Builder(
            builder: (context) => TextButton(
              onPressed: () {
                LayerX.dialog<void>(
                  builder: (dialogContext) => AlertDialog(
                    title: const Text('Builder dialog'),
                    actions: [
                      TextButton(
                        onPressed: () =>
                            LayerX.dismiss<void>(dialogContext),
                        child: const Text('Dismiss'),
                      ),
                    ],
                  ),
                );
              },
              child: const Text('Open builder'),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Open builder'));
    await tester.pumpAndSettle();

    expect(find.text('Builder dialog'), findsOneWidget);

    await tester.tap(find.text('Dismiss'));
    await tester.pumpAndSettle();

    expect(find.byType(AlertDialog), findsNothing);
  });
}
