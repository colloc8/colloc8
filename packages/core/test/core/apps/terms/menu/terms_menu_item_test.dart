/* 
 * Copyright (C) 2026 [The Organisation]  
 * This file is subject to the license agreement found in the   
 * root of this project in the file: license.md  
 */  

import 'package:flutter/material.dart';  
import 'package:core/core/apps/terms/menu/terms_menu_item.dart';
import 'package:flutter/widgets.dart';
import 'package:core/core/apps/terms/menu/terms_menu_item.dart';
import 'package:flutter_test/flutter_test.dart';  
import 'package:core/core/apps/terms/menu/terms_menu_item.dart';
import 'package:flutter/widgets.dart';
import 'package:core/core/apps/terms/menu/terms_menu_item.dart';
import 'package:material_ui/material_ui.dart';  
import 'package:core/core/apps/terms/menu/terms_menu_item.dart';
import 'package:flutter/widgets.dart';
import 'package:core/core/apps/terms/menu/terms_menu_item.dart';
import 'package:core/apps/terms/menu/terms_menu_item.dart';  
import 'package:core/core/apps/terms/menu/terms_menu_item.dart';
import 'package:flutter/widgets.dart';
import 'package:core/core/apps/terms/menu/terms_menu_item.dart';

void main() {  
  group('TermsMenuItem', () {  
    test('renders AppMenuItemStyled with correct title and routeName', () {  
      /// Verifies that TermsMenuItem renders an AppMenuItemStyled widget with the correct title and routeName.  
      final labels = {'terms': {'menu_item': 'Terms of Service'}};  
      final termsMenuItem = TermsMenuItem(labels: labels);  
      expect(termsMenuItem, isA<TermsMenuItem>());  

      final tester = WidgetTester();  
      await tester.pumpWidget(MaterialApp(home: termsMenuItem));  

      final appMenuItemStyledFinder = find.byType(AppMenuItemStyled);  
      expect(appMenuItemStyledFinder, findsOneWidget);  

      final titleText = tester.widget<AppMenuItemStyled>(appMenuItemStyledFinder).title;  
      expect(titleText, 'Terms of Service');  

      final routeName = tester.widget<AppMenuItemStyled>(appMenuItemStyledFinder).routeName;  
      expect(routeName, '/terms');  
    });  

    test('uses default title if labels do not contain terms menu item', () {  
      /// Verifies that TermsMenuItem uses a default title if the labels do not contain 'terms' key.  
      final labels = {'privacy': {'menu_item': 'Privacy Policy'}};  
      final termsMenuItem = TermsMenuItem(labels: labels);  

      final tester = WidgetTester();  
      await tester.pumpWidget(MaterialApp(home: termsMenuItem));  

      final appMenuItemStyledFinder = find.byType(AppMenuItemStyled);  
      expect(appMenuItemStyledFinder, findsOneWidget);  

      final titleText = tester.widget<AppMenuItemStyled>(appMenuItemStyledFinder).title;  
      expect(titleText, '');  
    });  
  });  
}
