/// Keyboard-safe form widgets.
library;

import 'package:flutter/material.dart';

/// Height reserved for a validation message so fields do not jump.
double reservedErrorHeight({double fontSize = 12, double lineHeight = 1.4}) =>
    fontSize * lineHeight + 8;

/// Scroll offset that brings a field above the keyboard.
double scrollOffsetForField({
  required double fieldTop,
  required double fieldHeight,
  required double viewportHeight,
  required double keyboardHeight,
  double margin = 24,
}) {
  final visibleBottom = viewportHeight - keyboardHeight - margin;
  final overflow = fieldTop + fieldHeight - visibleBottom;
  return overflow > 0 ? overflow : 0;
}

/// Moves focus through [nodes] in order; unfocuses after the last one.
class FocusChain {
  FocusChain(this.nodes);
  final List<FocusNode> nodes;
  void next(FocusNode current) {
    final i = nodes.indexOf(current);
    if (i < 0 || i == nodes.length - 1) {
      current.unfocus();
    } else {
      nodes[i + 1].requestFocus();
    }
  }

  TextInputAction actionFor(FocusNode node) =>
      node == nodes.last ? TextInputAction.done : TextInputAction.next;
}

/// A form whose submit button rides above the keyboard and whose body
/// scrolls so the focused field stays visible on small phones.
class KeyboardSafeForm extends StatelessWidget {
  const KeyboardSafeForm({
    super.key,
    required this.children,
    this.submit,
    this.formKey,
    this.padding = const EdgeInsets.all(16),
    this.scrollController,
  });
  final List<Widget> children;
  final Widget? submit;
  final GlobalKey<FormState>? formKey;
  final EdgeInsets padding;
  final ScrollController? scrollController;

  @override
  Widget build(BuildContext context) {
    final keyboard = MediaQuery.viewInsetsOf(context).bottom;
    return Form(
      key: formKey,
      child: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              controller: scrollController,
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              padding: padding,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: children,
              ),
            ),
          ),
          if (submit != null)
            SafeArea(
              top: false,
              child: Padding(
                padding: EdgeInsets.fromLTRB(16, 8, 16, keyboard > 0 ? 8 : 16),
                child: submit,
              ),
            ),
        ],
      ),
    );
  }
}

/// Wraps a field and always reserves space for its error message.
class KeyboardSafeField extends StatelessWidget {
  const KeyboardSafeField({super.key, required this.child, this.error});
  final Widget child;
  final String? error;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        child,
        SizedBox(
          height: reservedErrorHeight(),
          child: error == null
              ? null
              : Text(
                  error!,
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.error,
                    fontSize: 12,
                  ),
                ),
        ),
      ],
    );
  }
}
