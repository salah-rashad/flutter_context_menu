// BrowserContextMenu only does something on the web, so run with:
// flutter test --platform chrome
@TestOn('browser')
library;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_context_menu/flutter_context_menu.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late List<String> calls;

  setUp(() {
    calls = [];
    TestWidgetsFlutterBinding.ensureInitialized()
        .defaultBinaryMessenger
        .setMockMethodCallHandler(SystemChannels.contextMenu, (call) async {
      calls.add(call.method);
      return null;
    });
  });

  Widget app(List<String> regions) => Directionality(
        textDirection: TextDirection.ltr,
        child: Column(
          children: [
            for (final id in regions)
              ContextMenuRegion<void>(
                key: ValueKey(id),
                contextMenu: ContextMenu<void>(entries: const []),
                child: Text(id),
              ),
          ],
        ),
      );

  testWidgets('browser menu stays disabled while any region is mounted',
      (tester) async {
    await tester.pumpWidget(app(['rail', 'page']));
    await tester.pumpWidget(app(['rail']));

    expect(BrowserContextMenu.enabled, isFalse);
    expect(calls, ['disableContextMenu']);

    await tester.pumpWidget(app([]));

    expect(BrowserContextMenu.enabled, isTrue);
    expect(calls, ['disableContextMenu', 'enableContextMenu']);
  });

  testWidgets('browser menu stays disabled when a region is replaced',
      (tester) async {
    await tester.pumpWidget(app(['first']));
    await tester.pumpWidget(app(['second']));

    expect(BrowserContextMenu.enabled, isFalse);
    expect(calls, ['disableContextMenu']);

    await tester.pumpWidget(app([]));
    expect(BrowserContextMenu.enabled, isTrue);
  });

  testWidgets('a menu the app disabled itself is left disabled',
      (tester) async {
    await BrowserContextMenu.disableContextMenu();
    calls.clear();

    await tester.pumpWidget(app(['rail']));
    await tester.pumpWidget(app([]));

    expect(BrowserContextMenu.enabled, isFalse);
    expect(calls, isEmpty);

    await BrowserContextMenu.enableContextMenu();
  });
}
