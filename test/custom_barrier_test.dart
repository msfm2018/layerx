import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:layerx/layerx.dart';

void main() {
  setUp(() {
    LayerX.modalStack.clear();
    LayerX.isModalActive.value = false;
  });

  testWidgets('default barrier closes and completes with null', (tester) async {
    await tester.pumpWidget(MaterialApp(builder: LayerX.init(), home: const Scaffold()));
    final result = LayerX.custom<String>(const Text('modal'));
    await tester.pumpAndSettle();
    await tester.tapAt(const Offset(10, 10));
    await tester.pumpAndSettle();
    expect(await result, isNull);
    expect(find.text('modal'), findsNothing);
  });

  testWidgets('false ignores barrier and explicit dismiss returns result', (tester) async {
    await tester.pumpWidget(MaterialApp(builder: LayerX.init(), home: const Scaffold()));
    final result = LayerX.custom<String>(Builder(builder: (context) => TextButton(
      onPressed: () => LayerX.dismiss<String>(context, 'ok'),
      child: const Text('close'),
    )), barrierDismissible: false);
    await tester.pumpAndSettle();
    await tester.tapAt(const Offset(10, 10));
    await tester.pumpAndSettle();
    expect(find.text('close'), findsOneWidget);
    await tester.tap(find.text('close'));
    await tester.pumpAndSettle();
    expect(await result, 'ok');
  });

  testWidgets('explicit true allows barrier dismissal', (tester) async {
    await tester.pumpWidget(MaterialApp(builder: LayerX.init(), home: const Scaffold()));
    final result = LayerX.custom<void>(const Text('modal'), barrierDismissible: true);
    await tester.pumpAndSettle();
    await tester.tapAt(const Offset(10, 10));
    await tester.pumpAndSettle();
    await result;
    expect(find.text('modal'), findsNothing);
  });

  testWidgets('repeated barrier taps complete only once', (tester) async {
    await tester.pumpWidget(MaterialApp(builder: LayerX.init(), home: const Scaffold()));
    final result = LayerX.custom<void>(const Text('modal'));
    await tester.pumpAndSettle();
    await tester.tapAt(const Offset(10, 10));
    await tester.tapAt(const Offset(10, 10));
    await tester.pumpAndSettle();
    await result;
    expect(tester.takeException(), isNull);
  });

  testWidgets('stacked modals honor their own barrier settings', (tester) async {
    await tester.pumpWidget(MaterialApp(builder: LayerX.init(), home: const Scaffold()));
    final first = LayerX.custom<void>(Builder(builder: (context) => TextButton(
      onPressed: () => LayerX.dismiss<void>(context),
      child: const Text('first'),
    )), barrierDismissible: false);
    await tester.pumpAndSettle();
    final second = LayerX.custom<void>(const Text('second'));
    await tester.pumpAndSettle();
    await tester.tapAt(const Offset(10, 10));
    await tester.pumpAndSettle();
    await second;
    expect(find.text('first'), findsOneWidget);
    await tester.tapAt(const Offset(10, 10));
    await tester.pumpAndSettle();
    expect(find.text('first'), findsOneWidget);
    await tester.tap(find.text('first'));
    await tester.pumpAndSettle();
    await first;
  });
}
