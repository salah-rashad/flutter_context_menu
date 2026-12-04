<div align="center">
  <a href="#">
    <img src="https://user-images.githubusercontent.com/35843293/280504980-55b66c8f-455d-4b72-b7c5-9a021a362f53.png" alt="Logo" width="80" height="80"/>
  </a>
  <h1>Flutter Context Menu</h1>
  <p>
    A Flutter library that provides a flexible and customizable solution for creating and displaying context menus in Flutter applications. It allows you to easily add context menus to your UI, providing users with a convenient way to access additional options and actions specific to the selected item or area.
  </p>
  <a href="https://github.com/salah-rashad/flutter_context_menu/tree/main/example" target="_blank">
    View Example
  </a>
   · 
  <a href="https://github.com/salah-rashad/flutter_context_menu/issues/new?labels=bug&assignees=salah-rashad" target="_blank">
    Report Bug
  </a>
   · 
  <a href="https://github.com/salah-rashad/flutter_context_menu/issues/new?labels=enhancement&assignees=salah-rashad" target="_blank">
    Request Feature
  </a>
  <br/><br/>

  <a href="https://github.com/salah-rashad/flutter_context_menu/actions/workflows/analyze.yml" target="_blank">
    <img alt="GitHub Actions Workflow Status" src="https://img.shields.io/github/actions/workflow/status/salah-rashad/flutter_context_menu/analyze.yml?style=for-the-badge&logo=github&label=Analyze&labelColor=black">
  </a>
  <br/>

  <a href="https://pub.dev/packages/flutter_context_menu" target="_blank">
    <img alt="Pub Version" src="https://img.shields.io/pub/v/flutter_context_menu.svg?style=for-the-badge&label=pub&logo=dart&labelColor=black"/> 
  </a>
  <a href="https://github.com/salah-rashad/flutter_context_menu/tree/main/LICENSE" target="_blank">
    <img alt="License" src="https://img.shields.io/github/license/salah-rashad/flutter_context_menu.svg?style=for-the-badge&color=purple&labelColor=black"/> 
  </a>
  <a href="https://github.com/salah-rashad/flutter_context_menu/stargazers" target="_blank">
    <img alt="GitHub Stars" src="https://img.shields.io/github/stars/salah-rashad/flutter_context_menu.svg?style=for-the-badge&label=GitHub Stars&color=gold&labelColor=black"/>
  </a>

  <br/>

  <a href="https://pub.dev/packages/flutter_context_menu/score" target="_blank">
    <img alt="Pub Likes" src="https://img.shields.io/pub/likes/flutter_context_menu.svg?style=for-the-badge&label=likes&labelColor=black"/>
    <img alt="Pub Points" src="https://img.shields.io/pub/points/flutter_context_menu?style=for-the-badge&label=Points&labelColor=black&color=229954"/>
    <img alt="Pub Downloads" src="https://img.shields.io/pub/dm/flutter_context_menu.svg?style=for-the-badge&label=Downloads&labelColor=black&color=34495e"/>
  </a>
  <br/>
  <a href="https://thebsd.github.io/StandWithPalestine/" target="_blank">
    <img alt="Stand With Palestine" src="https://raw.githubusercontent.com/Safouene1/support-palestine-banner/master/StandWithPalestine.svg"/>
  </a>
  <br/><br/>

</div>

![Preview](assets/images/preview.gif)

[![zread](https://img.shields.io/badge/Ask_Zread-_.svg?style=for-the-badge&color=00b0aa&labelColor=000000&logo=data%3Aimage%2Fsvg%2Bxml%3Bbase64%2CPHN2ZyB3aWR0aD0iMTYiIGhlaWdodD0iMTYiIHZpZXdCb3g9IjAgMCAxNiAxNiIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0iTTQuOTYxNTYgMS42MDAxSDIuMjQxNTZDMS44ODgxIDEuNjAwMSAxLjYwMTU2IDEuODg2NjQgMS42MDE1NiAyLjI0MDFWNC45NjAxQzEuNjAxNTYgNS4zMTM1NiAxLjg4ODEgNS42MDAxIDIuMjQxNTYgNS42MDAxSDQuOTYxNTZDNS4zMTUwMiA1LjYwMDEgNS42MDE1NiA1LjMxMzU2IDUuNjAxNTYgNC45NjAxVjIuMjQwMUM1LjYwMTU2IDEuODg2NjQgNS4zMTUwMiAxLjYwMDEgNC45NjE1NiAxLjYwMDFaIiBmaWxsPSIjZmZmIi8%2BCjxwYXRoIGQ9Ik00Ljk2MTU2IDEwLjM5OTlIMi4yNDE1NkMxLjg4ODEgMTAuMzk5OSAxLjYwMTU2IDEwLjY4NjQgMS42MDE1NiAxMS4wMzk5VjEzLjc1OTlDMS42MDE1NiAxNC4xMTM0IDEuODg4MSAxNC4zOTk5IDIuMjQxNTYgMTQuMzk5OUg0Ljk2MTU2QzUuMzE1MDIgMTQuMzk5OSA1LjYwMTU2IDE0LjExMzQgNS42MDE1NiAxMy43NTk5VjExLjAzOTlDNS42MDE1NiAxMC42ODY0IDUuMzE1MDIgMTAuMzk5OSA0Ljk2MTU2IDEwLjM5OTlaIiBmaWxsPSIjZmZmIi8%2BCjxwYXRoIGQ9Ik0xMy43NTg0IDEuNjAwMUgxMS4wMzg0QzEwLjY4NSAxLjYwMDEgMTAuMzk4NCAxLjg4NjY0IDEwLjM5ODQgMi4yNDAxVjQuOTYwMUMxMC4zOTg0IDUuMzEzNTYgMTAuNjg1IDUuNjAwMSAxMS4wMzg0IDUuNjAwMUgxMy43NTg0QzE0LjExMTkgNS42MDAxIDE0LjM5ODQgNS4zMTM1NiAxNC4zOTg0IDQuOTYwMVYyLjI0MDFDMTQuMzk4NCAxLjg4NjY0IDE0LjExMTkgMS42MDAxIDEzLjc1ODQgMS42MDAxWiIgZmlsbD0iI2ZmZiIvPgo8cGF0aCBkPSJNNCAxMkwxMiA0TDQgMTJaIiBmaWxsPSIjZmZmIi8%2BCjxwYXRoIGQ9Ik00IDEyTDEyIDQiIHN0cm9rZT0iI2ZmZiIgc3Ryb2tlLXdpZHRoPSIxLjUiIHN0cm9rZS1saW5lY2FwPSJyb3VuZCIvPgo8L3N2Zz4K&logoColor=ffffff)](https://zread.ai/salah-rashad/flutter_context_menu)
## Features

- **`ContextMenu`**: The package includes a highly customizable context menu system that can be
  easily integrated into your Flutter application. It provides a seamless and intuitive user
  experience, enhancing the usability of your app.
- **Hierarchical Structure**: The context menu supports a hierarchical structure with submenu
  functionality. This enables you to create nested menus, providing a clear and organized
  representation of options and suboptions.
- **Selection Handling**: The package includes built-in selection handling for context menu items.
  It allows you to define callback functions for individual menu items, enabling you to execute
  specific actions or logic when an item is selected.
- **Customization Options**: Customize the appearance and behavior of the context menu to match your
  app's design and requirements. Modify the style, positioning, animation, and interaction of the
  menu to create a cohesive user interface.

- **Built-in Components**: The package includes built-in components, such as `MenuItem`,
  `MenuDivider`, and `MenuHeader`, that can be used in your context menu.

- **Cross Platform Support**: The package is compatible with multiple platforms, including Android,
  iOS, Web, and Desktop.

## Getting Started

### Installation

- #### Method 1 (Recommended):

  run this command in your terminal:

  ```bash
  flutter pub add flutter_context_menu
  ```

- #### Method 2:

  add this line to your `pubspec.yaml` dependencies:

  ```yaml
  dependencies:
      flutter_context_menu:
  ```

  then, run this command in your terminal:

  ```bash
  flutter pub get
  ```

## Usage

1. First, import the package:
    ```dart
    import 'package:flutter_context_menu/flutter_context_menu.dart';
    ```

2. Then, initialize a `ContextMenu` instance:

    ```dart
    // define your context menu entries
    final entries = <ContextMenuEntry>[
      const MenuHeader(text: "Context Menu"),
      MenuItem(
        label: const Text('Copy'),
        icon: const Icon(Icons.copy),
        onSelected: (value) {
          // implement copy
        },
      ),
      MenuItem(
        enabled: false, // disable this item
        label: const Text('Cut'),
        icon: const Icon(Icons.cut),
        onSelected: (value) {
          // implement cut
        },
      ),
      MenuItem(
        label: const Text('Paste'),
        icon: const Icon(Icons.paste),
        onSelected: (value) {
          // implement paste
        },
      ),
      const MenuDivider(),
      MenuItem.submenu(
        label: const Text('Edit'),
        icon: const Icon(Icons.edit),
        items: [
          MenuItem(
            label: const Text('Undo'),
            value: "Undo",
            icon: const Icon(Icons.undo),
            onSelected: (value) {
              // implement undo
            },
          ),
          MenuItem(
            label: const Text('Redo'),
            value: 'Redo',
            icon: const Icon(Icons.redo),
            onSelected: (value) {
              // implement redo
            },
          ),
        ],
      ),
    ];

    // initialize a context menu
    final menu = ContextMenu(
      entries: entries,
      position: const Offset(300, 300),
      padding: const EdgeInsets.all(8.0),
    );
    ```

3. Finally, to show the context menu, there are two ways:
    - **Method 1**: Directly calling one of the show methods.
      > This will show the context menu at the manually specified position.
      ```dart
      void showMenu() async {
        showContextMenu(context, contextMenu: menu);
        // or 
        final selectedValue = await menu.show(context);
        print(selectedValue);
      }
      ```

    - **Method 2**: Using the `ContextMenuRegion` widget to show the context menu when the user
      right-clicks or long-presses the region area.
      > This will show the context menu where the user clicks when the `position` property is not
      specified in the `ContextMenu` constructor.
      ```dart
      @override
      Widget build(BuildContext context) {
        return Column(
          children: [
            ContextMenuRegion(
              contextMenu: contextMenu,
              onItemSelected: (value) {
                print(value);
              },
              child: Container(
                color: Colors.indigo,
                height: 300,
                width: 300,
                child: const Center(
                  child: Text(
                    'Right click or long press!',
                  ),
                ),
              ),
            )
          ],
        );
      }
      ```

### Selectable text

To show the menu over selectable text, put the `ContextMenuRegion` **inside** the `SelectionArea`.
A `SelectionArea` (or `SelectableText`) handles right-clicks itself, so a region wrapped around it
never sees them. Turn off Flutter's own selection toolbar so only one menu shows. The selection
stays highlighted while the menu is open:

```dart
SelectionArea(
  contextMenuBuilder: (context, state) => const SizedBox.shrink(),
  onSelectionChanged: (content) => selectedText = content?.plainText ?? '',
  child: ContextMenuRegion<String>(
    contextMenu: ContextMenu(
      entries: const [MenuItem(label: Text('Copy'), value: 'copy')],
    ),
    onItemSelected: (value) {
      if (value == 'copy') Clipboard.setData(ClipboardData(text: selectedText));
    },
    child: const Text('Select me, then right-click the selection'),
  ),
)
```

## Customization

> **Theme**: By default, the context menu and its items uses the `MaterialApp`'s theme data for
> styling. However, you can customize the appearance and behavior of the context menu by modifying
> the theme data. Or individually by specifying a `BoxDecoration` in the `boxDecoration` property of
> the `ContextMenu`.

> **Custom Entries**: You can create your own context menu entries by subclassing the
> `ContextMenuEntry` class. This allows you to customize the appearance, behavior, and functionality
> of the context menu items.

## Learn More

- More info: Full documentation will be provided, inshallah 🙏
- See: [Full Example](https://github.com/salah-rashad/flutter_context_menu/tree/main/example)

## Feedback and Contributions

If you have any suggestions or feedback,
please [open an issue](https://github.com/salah-rashad/flutter_context_menu/issues/new)
or [create a pull request](https://github.com/salah-rashad/flutter_context_menu/pulls).

If you like this package, please [star](https://github.com/salah-rashad/flutter_context_menu) it and
follow me on [X](https://x.com/SalahRAhmed) and [GitHub](https://github.com/salah-rashad).

## License

This project is licensed under
the [BSD 3-Clause License](https://github.com/salah-rashad/flutter_context_menu/tree/main/LICENSE).

<br/><br/>

<div align="center"> 
  Made with ❤️ in Egypt 🇪🇬
  <br/>
  <h3 align="center"> 🇵🇸 Stand With Palestine 🇵🇸 </h3>
</div>
