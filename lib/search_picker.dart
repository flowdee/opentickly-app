import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'l10n/app_localizations.dart';
import 'web_style.dart';

class SearchPicker extends StatefulWidget {
  const SearchPicker({
    super.key,
    required this.child,
    required this.enabled,
    required this.tooltip,
    required this.searchHint,
    required this.options,
    required this.selected,
    required this.onSelect,
    this.multiple = false,
  });

  final Widget child;
  final bool enabled, multiple;
  final String tooltip, searchHint;
  final Map<int, String> options;
  final Set<int> selected;
  final ValueChanged<int> onSelect;

  @override
  State<SearchPicker> createState() => _SearchPickerState();
}

class _SearchPickerState extends State<SearchPicker> {
  final menu = MenuController();
  final buttonFocus = FocusNode();

  @override
  void dispose() {
    buttonFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RawMenuAnchor(
      controller: menu,
      childFocusNode: buttonFocus,
      builder: (_, controller, child) => Tooltip(
        message: widget.tooltip,
        child: InkWell(
          focusNode: buttonFocus,
          borderRadius: const BorderRadius.all(Radius.circular(18)),
          onTap: widget.enabled
              ? (controller.isOpen ? controller.close : controller.open)
              : null,
          child: child,
        ),
      ),
      overlayBuilder: (_, info) {
        const margin = 6.0;
        final width = math.min(300.0, info.overlaySize.width - 2 * margin);
        final left = info.anchorRect.left.clamp(
          margin,
          info.overlaySize.width - width - margin,
        );
        final top = info.anchorRect.bottom + margin;
        final height = math.min(360.0, info.overlaySize.height - top - margin);
        if (!widget.enabled || height < 60) return const SizedBox.shrink();
        return Positioned(
          top: top,
          left: left,
          width: width,
          child: TapRegion(
            groupId: info.tapRegionGroupId,
            onTapOutside: (_) => menu.close(),
            child: CallbackShortcuts(
              bindings: {
                const SingleActivator(LogicalKeyboardKey.escape): () {
                  menu.close();
                  buttonFocus.requestFocus();
                },
              },
              child: ConstrainedBox(
                constraints: BoxConstraints(maxHeight: height),
                child: _PickerPanel(
                  picker: widget,
                  onSelect: (id) {
                    if (!widget.multiple) {
                      menu.close();
                      buttonFocus.requestFocus();
                    }
                    widget.onSelect(id);
                  },
                ),
              ),
            ),
          ),
        );
      },
      child: widget.child,
    );
  }
}

class _PickerPanel extends StatefulWidget {
  const _PickerPanel({required this.picker, required this.onSelect});
  final SearchPicker picker;
  final ValueChanged<int> onSelect;

  @override
  State<_PickerPanel> createState() => _PickerPanelState();
}

class _PickerPanelState extends State<_PickerPanel> {
  final scroll = ScrollController();
  String query = '';

  @override
  void dispose() {
    scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final picker = widget.picker;
    final options = picker.options.entries
        .where((option) => option.value.toLowerCase().contains(query))
        .toList();
    const textStyle = TextStyle(fontSize: 13);
    return Material(
      color: canvas,
      elevation: 5,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
        side: const BorderSide(color: webBorder),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              autofocus: true,
              decoration: InputDecoration(
                hintText: picker.searchHint,
                prefixIcon: const Icon(Icons.search, size: 18),
                isDense: true,
              ),
              onChanged: (value) {
                if (scroll.hasClients) scroll.jumpTo(0);
                setState(() => query = value.trim().toLowerCase());
              },
            ),
            Flexible(
              child: Scrollbar(
                controller: scroll,
                child: ListView.builder(
                  controller: scroll,
                  shrinkWrap: true,
                  padding: const EdgeInsets.only(top: 4),
                  itemCount: options.isEmpty ? 1 : options.length,
                  itemBuilder: (_, index) {
                    if (options.isEmpty) {
                      return Padding(
                        padding: const EdgeInsets.all(10),
                        child: Text(AppLocalizations.of(context)!.noMatches),
                      );
                    }
                    final option = options[index];
                    final selected = picker.selected.contains(option.key);
                    final label = Text(option.value, style: textStyle);
                    if (picker.multiple) {
                      return CheckboxListTile(
                        key: ValueKey(option.key),
                        controlAffinity: ListTileControlAffinity.leading,
                        minTileHeight: 40,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 8,
                        ),
                        value: selected,
                        onChanged: (_) => widget.onSelect(option.key),
                        title: label,
                      );
                    }
                    return ListTile(
                      key: ValueKey(option.key),
                      selected: selected,
                      minTileHeight: 48,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 10,
                      ),
                      trailing: selected
                          ? const Icon(Icons.check, size: 16)
                          : null,
                      onTap: () => widget.onSelect(option.key),
                      title: label,
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
