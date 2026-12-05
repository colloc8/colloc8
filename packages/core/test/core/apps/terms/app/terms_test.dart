/* 
 * Copyright (C) 2026 [The Organisation]  
 * This file is subject to the license agreement found in the   
 * root of this project in the file: license.md  
 */  

import 'package:flutter/material.dart';  
import 'package:core/core/apps/terms/app/terms.dart';
import 'package:flutter_test/flutter_test.dart';  
import 'package:core/core/apps/terms/app/terms.dart';
import 'package:material_ui/material_ui.dart';  
import 'package:core/core/apps/terms/app/terms.dart';
import 'package:core/registry/app.dart';  
import 'package:core/core/apps/terms/app/terms.dart';
import 'package:core/keybindings.dart';  
import 'package:core/core/apps/terms/app/terms.dart';
import 'package:core/access_denied.dart';  
import 'package:core/core/apps/terms/app/terms.dart';

void main() {  
  group('Terms widget', () {  
    test('renders AccessDenied when user is not allowed', () {  
      /// Verifies that the widget returns AccessDenied if the user is not allowed.  
      final labels = {'terms': {'title': 'Terms and Conditions'}};  
      final context = TestBuildContext(labels: labels, isAllowed: false);  
      final widget = Terms();  
      expect(widget.build(context), isA<AccessDenied>());  
    });  

    test('renders Scaffold with AppBar and Drawer when user is allowed', () {  
      /// Verifies that the widget renders a Scaffold with an AppBar and Drawer if the user is allowed.  
      final labels = {'terms': {'title': 'Terms and Conditions'}};  
      final context = TestBuildContext(labels: labels, isAllowed: true);  
      final widget = Terms();  
      expect(widget.build(context), isA<Scaffold>());  
      final scaffold = widget.build(context) as Scaffold;  
      expect(scaffold.appBar, isA<AppBar>());  
      expect(scaffold.drawer, isA<AppMenu>());  
    });  

    test('pushes and pops keybindings in initState and dispose', () {  
      /// Verifies that the widget pushes a keybinding in initState and pops it in dispose.  
      final widget = Terms();  
      widget.initState();  
      expect(keybindings.keys, contains(widget._scaffoldKey));  
      widget.dispose();  
      expect(keybindings.keys, isNot(contains(widget._scaffoldKey)));  
    });  
  });  
}  

class TestBuildContext extends BuildContext {  
  final Map<String, dynamic> labels;  
  final bool isAllowed;  

  TestBuildContext({required this.labels, required this.isAllowed}) : super();  

  @override  
  T? maybeOf<T>() => null;  

  @override  
  T of<T>() => throw UnimplementedError();  

  @override  
  bool get hasAccessTo => isAllowed;  

  @override  
  Map<String, dynamic> get labels => this.labels;  
}
