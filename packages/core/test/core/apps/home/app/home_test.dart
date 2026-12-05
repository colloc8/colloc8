/*  
 * Copyright (C) 2026 [The Organisation]  
 * This file is subject to the license agreement found in the  
 * root of this project in the file: license.md  
 */  

import 'package:flutter/material.dart';  
import 'package:core/core/apps/home/app/home.dart';
import 'package:flutter/widgets.dart';
import 'package:core/core/apps/home/app/home.dart';
import 'package:flutter_test/flutter_test.dart';  
import 'package:core/core/apps/home/app/home.dart';
import 'package:flutter/widgets.dart';
import 'package:core/core/apps/home/app/home.dart';
import 'package:material_ui/material_ui.dart';  
import 'package:core/core/apps/home/app/home.dart';
import 'package:flutter/widgets.dart';
import 'package:core/core/apps/home/app/home.dart';
import 'package:core/registry/app.dart';  
import 'package:core/core/apps/home/app/home.dart';
import 'package:flutter/widgets.dart';
import 'package:core/core/apps/home/app/home.dart';
import 'package:core/config/config.dart';  
import 'package:core/core/apps/home/app/home.dart';
import 'package:flutter/widgets.dart';
import 'package:core/core/apps/home/app/home.dart';
import 'package:core/keybindings/keybindings.dart';  
import 'package:core/core/apps/home/app/home.dart';
import 'package:flutter/widgets.dart';
import 'package:core/core/apps/home/app/home.dart';
import 'package:core/access_denied/access_denied.dart';  
import 'package:core/core/apps/home/app/home.dart';
import 'package:flutter/widgets.dart';
import 'package:core/core/apps/home/app/home.dart';

void main() {  
  group('Home widget', () {  
    test('renders Scaffold with AppBar and Drawer', () {  
      /// Verifies that the Home widget renders a Scaffold with an AppBar and Drawer.  
      final homeWidget = Home();  
      expect(homeWidget, isA<Home>());  

      final tester = WidgetTester();  
      await tester.pumpWidget(MaterialApp(home: homeWidget));  

      expect(find.byType(Scaffold), findsOneWidget);  
      expect(find.byType(AppBar), findsOneWidget);  
      expect(find.byType(Drawer), findsOneWidget);  
    });  

    test('renders AccessDenied when not allowed', () {  
      /// Verifies that the Home widget renders AccessDenied when not allowed.  
      final config = Config(session: Session(id: 'test_id'));  
      final context = TestBuildContext(config: config, isAllowed: false);  

      final homeWidget = Home();  
      expect(homeWidget, isA<Home>());  

      final tester = WidgetTester();  
      await tester.pumpWidget(MaterialApp(home: homeWidget));  

      expect(find.byType(AccessDenied), findsOneWidget);  
    });  

    test('pushes and pops keybindings', () {  
      /// Verifies that the Home widget pushes and pops a keybinding.  
      final homeWidget = Home();  
      expect(homeWidget, isA<Home>());  

      final tester = WidgetTester();  
      await tester.pumpWidget(MaterialApp(home: homeWidget));  

      expect(keybindings.keys.length, 1);  
    });  
  });  
}
