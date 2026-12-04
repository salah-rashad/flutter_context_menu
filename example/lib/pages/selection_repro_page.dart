import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_context_menu/flutter_context_menu.dart';

/// Manual repro for issue #48: the text selection highlight inside a
/// `SelectionArea` disappears when the context menu opens, although the
/// selection itself survives (Copy still copies it).
///
/// Each panel nests the widgets differently. The last panel uses Flutter's
/// own selection toolbar (no package) as a control.
class SelectionReproPage extends StatefulWidget {
  const SelectionReproPage({super.key});

  @override
  State<SelectionReproPage> createState() => _SelectionReproPageState();
}

const _sample =
    'The quick brown fox jumps over the lazy dog. Select a few words of this '
    'sentence with the mouse, then right-click ON the highlighted words.';

class _SelectionReproPageState extends State<SelectionReproPage> {
  /// Last selected text reported by each panel, keyed by panel title.
  final Map<String, String> _selected = {};
  String _primaryFocus = '';

  @override
  void initState() {
    super.initState();
    FocusManager.instance.addListener(_onFocusChanged);
    _onFocusChanged();
  }

  @override
  void dispose() {
    FocusManager.instance.removeListener(_onFocusChanged);
    super.dispose();
  }

  void _onFocusChanged() {
    final focus = FocusManager.instance.primaryFocus;
    final label = focus == null
        ? 'none'
        : '${focus.debugLabel ?? focus.runtimeType} '
            '(context: ${focus.context?.widget.runtimeType})';
    if (label == _primaryFocus) return;
    // The focus listener can fire during a build; defer the rebuild.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) setState(() => _primaryFocus = label);
    });
  }

  void _setSelected(String panel, String text) {
    setState(() => _selected[panel] = text);
  }

  ContextMenu<String> _menu(String panel) => ContextMenu<String>(
        entries: [
          MenuHeader(text: panel),
          const MenuItem(
            label: Text('Copy'),
            value: 'copy',
            icon: Icon(Icons.copy_rounded),
          ),
          const MenuItem(
            label: Text('Show selected text'),
            value: 'show',
            icon: Icon(Icons.text_fields_rounded),
          ),
        ],
      );

  void _onItemSelected(String panel, String? value) {
    final text = _selected[panel] ?? '';
    final messenger = ScaffoldMessenger.of(context)..clearSnackBars();
    switch (value) {
      case 'copy':
        Clipboard.setData(ClipboardData(text: text));
        messenger.showSnackBar(SnackBar(content: Text('Copied: "$text"')));
      case 'show':
        messenger.showSnackBar(SnackBar(content: Text('Selected: "$text"')));
    }
  }

  @override
  Widget build(BuildContext context) {
    const a = 'A. ContextMenuRegion > SelectionArea > Text';
    const b = 'B. ContextMenuRegion > SelectableText';
    const c = 'C. SelectionArea > ContextMenuRegion > Text';
    const d = 'D. Control: SelectionArea with Flutter toolbar (no package)';

    return Scaffold(
      appBar: AppBar(title: const Text('Issue #48: selection highlight')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Steps: drag to select a few words, then right-click on the '
            'highlighted words (right-clicking outside the selection makes '
            'Flutter collapse it or select another word, which is expected). '
            'C is the supported setup: the highlight must stay while the menu '
            'is open, and "Copy" / "Show selected text" must return the '
            'selection. A and B never open the package menu because the '
            'selectable widget handles the right-click itself. D is the '
            'Flutter-only control.',
          ),
          const SizedBox(height: 8),
          Text('Primary focus: $_primaryFocus',
              style: Theme.of(context).textTheme.bodySmall),
          const SizedBox(height: 16),
          _Panel(
            title: a,
            selected: _selected[a],
            child: ContextMenuRegion<String>(
              contextMenu: _menu(a),
              onItemSelected: (v) => _onItemSelected(a, v),
              child: SelectionArea(
                // Disable Flutter's own toolbar so only the package menu shows.
                contextMenuBuilder: (_, __) => const SizedBox.shrink(),
                onSelectionChanged: (content) =>
                    _setSelected(a, content?.plainText ?? ''),
                child: const Text(_sample),
              ),
            ),
          ),
          _Panel(
            title: b,
            selected: _selected[b],
            child: ContextMenuRegion<String>(
              contextMenu: _menu(b),
              onItemSelected: (v) => _onItemSelected(b, v),
              child: SelectableText(
                _sample,
                contextMenuBuilder: (_, __) => const SizedBox.shrink(),
                onSelectionChanged: (selection, _) =>
                    _setSelected(b, selection.textInside(_sample)),
              ),
            ),
          ),
          _Panel(
            title: c,
            selected: _selected[c],
            child: SelectionArea(
              contextMenuBuilder: (_, __) => const SizedBox.shrink(),
              onSelectionChanged: (content) =>
                  _setSelected(c, content?.plainText ?? ''),
              child: ContextMenuRegion<String>(
                contextMenu: _menu(c),
                onItemSelected: (v) => _onItemSelected(c, v),
                child: const Text(_sample),
              ),
            ),
          ),
          _Panel(
            title: d,
            selected: _selected[d],
            child: SelectionArea(
              onSelectionChanged: (content) =>
                  _setSelected(d, content?.plainText ?? ''),
              child: const Text(_sample),
            ),
          ),
        ],
      ),
    );
  }
}

class _Panel extends StatelessWidget {
  const _Panel({required this.title, required this.child, this.selected});

  final String title;
  final Widget child;
  final String? selected;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: theme.textTheme.titleSmall),
            const SizedBox(height: 12),
            child,
            const SizedBox(height: 12),
            Text(
              'Tracked selection: "${selected ?? ''}"',
              style: theme.textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}
