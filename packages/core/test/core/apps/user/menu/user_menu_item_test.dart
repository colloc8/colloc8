/* 
 * Copyright (C) 2026 [The Organisation]  
 * This file is subject to the license agreement found in the   
 * root of this project in the file: license.md  
 */  

import 'package:flutter/material.dart';  
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';  
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';  
import 'package:flutter/widgets.dart';
import 'package:core/core/apps/user/menu/user_menu_item.dart';  
import 'package:flutter/widgets.dart';

void main() {  
  group('UserMenuItem', () {  
    test('renders AppMenuItem with correct properties', () {  
      /// Verifies that UserMenuItem renders an AppMenuItem with the expected properties.  
      final labels = {'user': {'menu_item': 'User Menu Item'}};  
      final widget = MaterialApp(  
        home: Scaffold(  
          body: UserMenuItem(labels: labels),  
        ),  
      );  

      expectLater(find.byType(AppMenuItem), findsOneWidget);  
      expectLater(find.text('User Menu Item'), findsOneWidget);  
    });  

    test('uses default title if label is missing', () {  
      /// Verifies that UserMenuItem uses a default title if the label is missing.  
      final labels = {'user': {'menu_item': null}};  
      final widget = MaterialApp(  
        home: Scaffold(  
          body: UserMenuItem(labels: labels),  
        ),  
      );  

      expectLater(find.text(''), findsOneWidget);  
    });  

    test('uses provided icon', () {  
      /// Verifies that UserMenuItem uses the provided icon.  
      final widget = MaterialApp(  
        home: Scaffold(  
          body: UserMenuItem(labels: {'user': {'menu_item': 'User Menu Item'}}),  
        ),  
      );  

      expectLater(find.byIcon(Icons.account_circle), findsOneWidget);  
    });  

    test('uses provided routeName', () {  
      /// Verifies that UserMenuItem uses the provided routeName.  
      final widget = MaterialApp(  
        home: Scaffold(  
          body: UserMenuItem(labels: {'user': {'menu_item': 'User Menu Item'}}),  
        ),  
      );  

      expectLater(find.byType(MaterialApp).evaluate().first.routeSettings.name, '/user');  
    });  
  });  
}
