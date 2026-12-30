import 'package:flutter/material.dart';
import 'package:keyboard_safe_form/keyboard_safe_form.dart';

void main() => runApp(
      const MaterialApp(
        home: Scaffold(
          body: KeyboardSafeForm(
            children: [
              TextField(decoration: InputDecoration(labelText: 'Email'))
            ],
            submit: ElevatedButton(onPressed: null, child: Text('Continue')),
          ),
        ),
      ),
    );
