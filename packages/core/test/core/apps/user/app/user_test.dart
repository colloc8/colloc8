/* 
 * Copyright (C) 2026 [The Organisation]  
 * This file is subject to the license agreement found in the  
 * root of this project in the file: license.md  
 */  

import 'package:flutter/material.dart';  
import 'package:core/core/apps/user/app/user.dart';
import 'package:flutter/widgets.dart';
import 'package:core/core/apps/user/app/user.dart';
import 'package:flutter_test/flutter_test.dart';  
import 'package:core/core/apps/user/app/user.dart';
import 'package:flutter/widgets.dart';
import 'package:core/core/apps/user/app/user.dart';
import 'package:material_ui/material_ui.dart';  
import 'package:core/core/apps/user/app/user.dart';
import 'package:flutter/widgets.dart';
import 'package:core/core/apps/user/app/user.dart';
import 'package:core/registry/app.dart';  
import 'package:core/core/apps/user/app/user.dart';
import 'package:flutter/widgets.dart';
import 'package:core/core/apps/user/app/user.dart';
import 'package:core/registry/settings.dart';  
import 'package:core/core/apps/user/app/user.dart';
import 'package:flutter/widgets.dart';
import 'package:core/core/apps/user/app/user.dart';

void main() {  
  group('User widget', () {  
    test('renders AccessDenied when user is not allowed', () {  
      /// Verifies that the widget returns AccessDenied if the user is not allowed.  
      final context = MockBuildContext();  
      when(context.isAllowed('user')).thenReturn(false);  
      final widget = User();  
      expect(widget.build(context), isA<AccessDenied>());  
    });  

    test('renders Scaffold with AppBar and Drawer', () {  
      /// Verifies that the widget renders a Scaffold with an AppBar and Drawer.  
      final context = MockBuildContext();  
      when(context.isAllowed('user')).thenReturn(true);  
      when(context.labels['user']).thenReturn({'title': 'User Page'});  
      final widget = User();  
      expect(widget.build(context), isA<Scaffold>());  
      expect(find.byType(AppBar), findsOneWidget);  
      expect(find.byType(Drawer), findsOneWidget);  
    });  

    test('renders ListView with settings items', () {  
      /// Verifies that the widget renders a ListView with settings items.  
      final context = MockBuildContext();  
      when(context.isAllowed('user')).thenReturn(true);  
      when(context.labels['user']).thenReturn({'title': 'User Page'});  
      when(settings.length).thenReturn(2);  
      when(settings.values.elementAt(0)).thenReturn((context) => Container());  
      when(settings.values.elementAt(1)).thenReturn((context) => Container());  
      final widget = User();  
      expect(widget.build(context), isA<Scaffold>());  
      expect(find.byType(ListView), findsOneWidget);  
      expect(find.byType(Container), findsNWidgets(2));  
    });  

    test('renders Divider between settings items', () {  
      /// Verifies that the widget renders a Divider between settings items.  
      final context = MockBuildContext();  
      when(context.isAllowed('user')).thenReturn(true);  
      when(context.labels['user']).thenReturn({'title': 'User Page'});  
      when(settings.length).thenReturn(2);  
      when(settings.values.elementAt(0)).thenReturn((context) => Container());  
      when(settings.values.elementAt(1)).thenReturn((context) => Container());  
      final widget = User();  
      expect(widget.build(context), isA<Scaffold>());  
      expect(find.byType(ListView), findsOneWidget);  
      expect(find.byType(Container), findsNWidgets(2));  
      expect(find.byType(Divider), findsNWidgets(1));  
    });  
  });  
}
