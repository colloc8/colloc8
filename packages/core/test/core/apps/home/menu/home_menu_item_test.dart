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
import 'package:core/core/apps/home/menu/home_menu_item.dart';  
import 'package:flutter/widgets.dart';

void main() {  
  group('HomeMenuItem', () {  
    test('renders AppMenuItem with correct properties', () {  
      /// Verifies that HomeMenuItem renders an AppMenuItem with the expected properties.  
      final labels = {'home': {'menu_item': 'Home'}};
      final widget = HomeMenuItem(labels: labels);
      expect(widget, isA<HomeMenuItem>());
      expect(find.byType(AppMenuItem), findsOneWidget);
    });  

    test('uses provided labels for menu item', () {  
      /// Verifies that the AppMenuItem uses the provided labels for its properties.  
      final labels = {'home': {'menu_item': 'Custom Home'}};
      final widget = HomeMenuItem(labels: labels);
      expect(find.text('Custom Home'), findsOneWidget);
    });  

    test('uses default title if label is missing', () {  
      /// Verifies that the AppMenuItem uses a default title if the label is missing.  
      final labels = {'home': {}};
      final widget = HomeMenuItem(labels: labels);
      expect(find.text(""), findsOneWidget);
    });  

    test('sets permissionKey to "home"', () {  
      /// Verifies that the AppMenuItem sets the permissionKey to "home".  
      final labels = {'home': {'menu_item': 'Home'}};
      final widget = HomeMenuItem(labels: labels);
      expect(find.byType(AppMenuItem).evaluate().first.widget as AppMenuItem, hasProperty('permissionKey', 'home'));
    });  

    test('sets icon to Icons.home', () {  
      /// Verifies that the AppMenuItem sets the icon to Icons.home.  
      final labels = {'home': {'menu_item': 'Home'}};
      final widget = HomeMenuItem(labels: labels);
      expect(find.byType(AppMenuItem).evaluate().first.widget as AppMenuItem, hasProperty('icon', Icons.home));
    });  

    test('sets routeName to "/"', () {  
      /// Verifies that the AppMenuItem sets the routeName to "/".  
      final labels = {'home': {'menu_item': 'Home'}};
      final widget = HomeMenuItem(labels: labels);
      expect(find.byType(AppMenuItem).evaluate().first.widget as AppMenuItem, hasProperty('routeName', '/'));
    });  
  });
}
