/* 
 * Copyright (C) 2026 [The Organisation]  
 * This file is subject to the license agreement found in the  
 * root of this project in the file: license.md  
 */  

import 'package:flutter/material.dart';  
import 'package:core/core/apps/ai/menu/ai_menu_item.dart';
import 'package:flutter/widgets.dart';
import 'package:core/core/apps/ai/menu/ai_menu_item.dart';
import 'package:flutter_test/flutter_test.dart';  
import 'package:core/core/apps/ai/menu/ai_menu_item.dart';
import 'package:flutter/widgets.dart';
import 'package:core/core/apps/ai/menu/ai_menu_item.dart';
import 'package:material_ui/material_ui.dart';  
import 'package:core/core/apps/ai/menu/ai_menu_item.dart';
import 'package:flutter/widgets.dart';
import 'package:core/core/apps/ai/menu/ai_menu_item.dart';
import '../../../../layout/widgets/app_menu_item.dart';  
import 'package:core/core/apps/ai/menu/ai_menu_item.dart';
import 'package:flutter/widgets.dart';
import 'package:core/core/apps/ai/menu/ai_menu_item.dart';
import 'package:core/lib/ai_menu_item.dart';;  
import 'package:core/core/apps/ai/menu/ai_menu_item.dart';
import 'package:flutter/widgets.dart';
import 'package:core/core/apps/ai/menu/ai_menu_item.dart';

void main() {  
  group('AiMenuItem', () {  
    test('renders AppMenuItem with correct properties', () {  
      /// Verifies that AiMenuItem renders an AppMenuItem with the correct properties.  
      final labels = {'ai': {'menu_item': 'AI Menu Item'}};  
      final widget = AiMenuItem(labels: labels);  
      expect(widget, isA<AppMenuItem>());  
      expect(find.byIcon(Icons.psychology), findsOneWidget);  
      expect(find.text('AI Menu Item'), findsOneWidget);  
      expect(find.byType(AppMenuItem).evaluate().first.widget as AppMenuItem, hasProperty('permissionKey', 'ai'));  
    });  

    test('renders empty title if labels are missing', () {  
      /// Verifies that AiMenuItem renders an empty title if the labels are missing.  
      final widget = AiMenuItem(labels: {});  
      expect(widget, isA<AppMenuItem>());  
      expect(find.text(''), findsOneWidget);  
    });  

    test('renders routeName as expected', () {  
      /// Verifies that AiMenuItem renders the correct routeName.  
      final labels = {'ai': {'menu_item': 'AI Menu Item'}};  
      final widget = AiMenuItem(labels: labels);  
      expect(widget, isA<AppMenuItem>());  
      expect(find.byType(AppMenuItem).evaluate().first.widget as AppMenuItem, hasProperty('routeName', '/ai'));  
    });  
  });  
}
