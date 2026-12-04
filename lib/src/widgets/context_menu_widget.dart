import 'package:flutter/material.dart';

import '../core/utils/shortcuts/menu_shortcuts.dart';
import 'context_menu_provider.dart';
import 'context_menu_state.dart';
import 'context_menu_widget_view.dart';

/// Widget that displays the context menu.
///
/// This widget is used internally.
///
/// see:
/// - [ContextMenuState]

class ContextMenuWidget<T> extends StatelessWidget {
  final ContextMenuState<T> menuState;

  const ContextMenuWidget({
    super.key,
    required this.menuState,
  });

  @override
  Widget build(BuildContext context) {
    return ContextMenuProvider<T>(
      state: menuState,
      child: Builder(
        builder: (context) {
          final state = ContextMenuState.of<T>(context);
          state.verifyPosition(context);

          return Positioned(
            key: state.key,
            left: state.position.dx,
            top: state.position.dy,
            child: OverlayPortal(
              controller: state.overlayController,
              overlayChildBuilder: state.submenuBuilder,
              // Attaches the menu's focus under the widget that opened it, so
              // that widget keeps focus (and, for a SelectionArea, its
              // selection) while the menu is open.
              child: Focus(
                parentNode: state.focusParent,
                canRequestFocus: false,
                skipTraversal: true,
                includeSemantics: false,
                // On the web a SelectionArea drops its selection when a tap
                // lands outside it; taps on the menu count as inside, like
                // Flutter's own selection toolbar.
                child: TapRegion(
                  groupId: SelectableRegion,
                  child: CallbackShortcuts(
                    bindings: defaultMenuShortcuts(context, state)
                      ..addAll(state.shortcuts),
                    child: FocusScope(
                      autofocus: true,
                      node: state.focusScopeNode,
                      child: Opacity(
                        opacity: state.isPositionVerified ? 1.0 : 0.0,
                        child: ContextMenuWidgetView<T>(
                          menu: state.menu,
                          spawnAnchor: state.spawnAnchor,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
