# keyboard_safe_form

[![pub package](https://img.shields.io/pub/v/keyboard_safe_form.svg)](https://pub.dev/packages/keyboard_safe_form) [![pub points](https://img.shields.io/pub/points/keyboard_safe_form)](https://pub.dev/packages/keyboard_safe_form/score) [![likes](https://img.shields.io/pub/likes/keyboard_safe_form)](https://pub.dev/packages/keyboard_safe_form)

**Forms that never hide behind the keyboard.**

## Why

On small phones the software keyboard covers the focused field, the validation error and the submit button. Users scroll, lose context, and abandon checkout / login / onboarding forms. Layout jumps when an error appears make it worse.

## Features

- Submit button rides above the keyboard inside a `SafeArea`
- Scrollable body with drag-to-dismiss keyboard
- `KeyboardSafeField` reserves error space, so fields never jump when validation appears
- `FocusChain` moves Next → Next → Done across fields and unfocuses at the end
- Pure helpers `scrollOffsetForField` / `reservedErrorHeight` you can unit-test without widgets
- Zero dependencies beyond Flutter

## Installation

```yaml
dependencies:
  keyboard_safe_form: ^0.1.1
```

```bash
flutter pub add keyboard_safe_form
```

## Usage

```dart
import 'package:flutter/material.dart';
import 'package:keyboard_safe_form/keyboard_safe_form.dart';

final emailFocus = FocusNode();
final passwordFocus = FocusNode();
final chain = FocusChain([emailFocus, passwordFocus]);

KeyboardSafeForm(
  formKey: formKey,
  children: [
    KeyboardSafeField(
      error: emailError, // space is reserved even when null
      child: TextFormField(
        focusNode: emailFocus,
        textInputAction: chain.actionFor(emailFocus),
        onFieldSubmitted: (_) => chain.next(emailFocus),
        decoration: const InputDecoration(labelText: 'Email'),
      ),
    ),
    KeyboardSafeField(
      child: TextFormField(
        focusNode: passwordFocus,
        obscureText: true,
        textInputAction: chain.actionFor(passwordFocus),
        onFieldSubmitted: (_) => chain.next(passwordFocus),
        decoration: const InputDecoration(labelText: 'Password'),
      ),
    ),
  ],
  submit: ElevatedButton(onPressed: submit, child: const Text('Continue')),
)
```

## API

| API | Description |
| --- | --- |
| `KeyboardSafeForm` | Scrollable form; `children`, optional pinned `submit`, `formKey`, `padding`, `scrollController` |
| `KeyboardSafeField` | Wraps a field, always reserves error height; `error` text shown in theme error colour |
| `FocusChain` | `next(node)`, `actionFor(node)` → next/done |
| `scrollOffsetForField(...)` | Pixels to scroll so a field sits above the keyboard |
| `reservedErrorHeight(...)` | Height reserved for one validation line |

## How it works

Built only on `MediaQuery.viewInsets` (keyboard height), `SingleChildScrollView` with `ScrollViewKeyboardDismissBehavior.onDrag`, and a pinned submit area whose bottom padding adapts when the keyboard is open. No platform channels, no state-management dependency — drop it into any existing `Form`.

## Example

See [`example/example.dart`](example/example.dart) for a runnable minimal example.

## Contributing

Issues and pull requests are welcome on [GitHub](https://github.com/romaan-khan/keyboard_safe_form).

## License

MIT © Romaan Ahmad Khan
