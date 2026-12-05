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
import 'package:core/core/apps/stats/menu/stats_menu_item.dart'; 
import 'package:flutter/widgets.dart';

void main() { 
  group('StatsMenuItem', () { 
    test('renders AppMenuItemStyled with correct title and routeName', () { 
      /// Verifies that StatsMenuItem renders an AppMenuItemStyled with the correct title and routeName. 
      final labels = {'stats': {'menu_item': 'Statistics'}}; 
      final widget = StatsMenuItem(labels: labels); 
      expect(widget, isA<StatsMenuItem>()); 

      // Build the widget tree and find the AppMenuItemStyled widget 
      final tester = WidgetTester(); 
      await tester.pumpWidget(MaterialApp(home: widget)); 
      final appMenuItemStyledFinder = find.byType(AppMenuItemStyled); 
      expect(appMenuItemStyledFinder, findsOneWidget); 

      // Verify the properties of the AppMenuItemStyled widget 
      final appMenuItemStyled = tester.widget<AppMenuItemStyled>(appMenuItemStyledFinder); 
      expect(appMenuItemStyled.title, 'Statistics'); 
      expect(appMenuItemStyled.routeName, '/stats'); 
      expect(appMenuItemStyled.textAlign, TextAlign.center); 
    }); 

    test('uses default title if labels do not contain the expected key', () { 
      /// Verifies that StatsMenuItem uses a default title if the labels do not contain the expected key. 
      final labels = {'other': {'menu_item': 'Other'}}; 
      final widget = StatsMenuItem(labels: labels); 

      // Build the widget tree and find the AppMenuItemStyled widget 
      final tester = WidgetTester(); 
      await tester.pumpWidget(MaterialApp(home: widget)); 
      final appMenuItemStyledFinder = find.byType(AppMenuItemStyled); 
      expect(appMenuItemStyledFinder, findsOneWidget); 

      // Verify the properties of the AppMenuItemStyled widget 
      final appMenuItemStyled = tester.widget<AppMenuItemStyled>(appMenuItemStyledFinder); 
      expect(appMenuItemStyled.title, ''); 
    }); 
  }); 
}
