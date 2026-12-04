import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_context_menu/flutter_context_menu.dart';
import 'package:flutter_test/flutter_test.dart';

// Issue #48: opening the menu over a SelectionArea must not clear the
// selection. SelectionArea clears it as soon as it loses focus.
void main() {
  const text = 'The quick brown fox jumps over the lazy dog';
  const desktop = TargetPlatformVariant(
    {TargetPlatform.macOS, TargetPlatform.windows, TargetPlatform.linux},
  );

  late FocusNode selectionFocus;
  late String? selectedText;
  late List<String?> selectedValues;

  setUp(() {
    selectionFocus = FocusNode(debugLabel: 'SelectionArea');
    selectedText = null;
    selectedValues = [];
  });

  tearDown(() => selectionFocus.dispose());

  Widget app() => MaterialApp(
        home: Scaffold(
          body: Center(
            child: SelectionArea(
              focusNode: selectionFocus,
              contextMenuBuilder: (_, __) => const SizedBox.shrink(),
              onSelectionChanged: (content) =>
                  selectedText = content?.plainText,
              child: ContextMenuRegion<String>(
                contextMenu: ContextMenu<String>(
                  entries: const [
                    MenuItem(label: Text('Copy'), value: 'copy'),
                    MenuItem(label: Text('Paste'), value: 'paste'),
                  ],
                ),
                onItemSelected: selectedValues.add,
                child: const Text(text),
              ),
            ),
          ),
        ),
      );

  /// Selects the start of [text] with a mouse drag, then right-clicks on it.
  ///
  /// Returns the text that was selected before the menu opened.
  Future<String> selectAndOpenMenu(WidgetTester tester) async {
    // SelectionArea only clears its selection on focus loss while the app is
    // resumed, which is not the default state in tests.
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    final rect = tester.getRect(find.text(text));
    final start = rect.centerLeft + const Offset(2, 0);
    final end = rect.center;

    final drag =
        await tester.startGesture(start, kind: PointerDeviceKind.mouse);
    await tester.pump();
    await drag.moveTo(end);
    await tester.pump();
    await drag.up();
    await tester.pumpAndSettle();

    expect(selectedText, isNotEmpty, reason: 'drag should select text');
    expect(selectionFocus.hasFocus, isTrue);
    final selection = selectedText!;

    await tester.tapAt(
      start + const Offset(4, 0),
      kind: PointerDeviceKind.mouse,
      buttons: kSecondaryMouseButton,
    );
    await tester.pumpAndSettle();
    expect(find.text('Copy'), findsOneWidget, reason: 'menu should be open');
    return selection;
  }

  testWidgets('keeps the selection while the menu is open', (tester) async {
    await tester.pumpWidget(app());
    final selection = await selectAndOpenMenu(tester);

    expect(selectionFocus.hasFocus, isTrue);
    expect(selectedText, selection);
  }, variant: desktop);

  testWidgets('selection is still there when a menu item is clicked',
      (tester) async {
    await tester.pumpWidget(app());
    final selection = await selectAndOpenMenu(tester);

    await tester.tap(find.text('Copy'));
    await tester.pumpAndSettle();

    expect(selectedValues, ['copy']);
    expect(find.text('Paste'), findsNothing, reason: 'menu should close');
    expect(selectedText, selection);
    expect(selectionFocus.hasFocus, isTrue);
  }, variant: desktop);

  testWidgets('keyboard navigation still works and focus comes back',
      (tester) async {
    await tester.pumpWidget(app());
    final selection = await selectAndOpenMenu(tester);

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();

    expect(selectedValues, ['paste']);
    expect(selectedText, selection);
    expect(FocusManager.instance.primaryFocus, selectionFocus);
  }, variant: desktop);

  testWidgets('Escape closes the menu and keeps the selection', (tester) async {
    await tester.pumpWidget(app());
    final selection = await selectAndOpenMenu(tester);

    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();

    expect(find.text('Copy'), findsNothing);
    expect(selectedValues, isEmpty);
    expect(selectedText, selection);
    expect(FocusManager.instance.primaryFocus, selectionFocus);
  }, variant: desktop);

  testWidgets('submenus still work with the keyboard', (tester) async {
    final values = <String?>[];
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: ContextMenuRegion<String>(
          contextMenu: ContextMenu<String>(
            entries: const [
              MenuItem.submenu(
                label: Text('New'),
                items: [
                  MenuItem(label: Text('File'), value: 'file'),
                  MenuItem(label: Text('Folder'), value: 'folder'),
                ],
              ),
            ],
          ),
          onItemSelected: values.add,
          child: Container(color: Colors.white),
        ),
      ),
    ));

    await tester.tapAt(
      const Offset(100, 100),
      kind: PointerDeviceKind.mouse,
      buttons: kSecondaryMouseButton,
    );
    await tester.pumpAndSettle();
    expect(find.text('New'), findsOneWidget, reason: 'menu should be open');

    for (final key in [
      LogicalKeyboardKey.arrowDown,
      LogicalKeyboardKey.arrowRight,
      LogicalKeyboardKey.arrowDown,
      LogicalKeyboardKey.arrowDown,
      LogicalKeyboardKey.enter,
    ]) {
      await tester.sendKeyEvent(key);
      await tester.pumpAndSettle();
    }

    expect(values.last, 'folder');
    expect(find.text('New'), findsNothing);
  }, variant: desktop);
}
