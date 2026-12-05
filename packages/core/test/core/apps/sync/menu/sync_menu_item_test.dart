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
import 'package:core/core/apps/sync/menu/sync_menu_item.dart';  
import 'package:flutter/widgets.dart';

void main() {  
  group('SyncMenuItem', () {  
    test('renders AppMenuItem with correct properties', () {  
      /// Verifies that SyncMenuItem renders an AppMenuItem with the expected properties.  
      final labels = {'sync': {'menu_item': 'Sync Item'}};  
      final syncMenuItem = SyncMenuItem(labels: labels);  
      expect(syncMenuItem, isA<Widget>());  

      // Build the widget and pump it to get a rendered result  
      final tester = WidgetTester();  
      await tester.pumpWidget(MaterialApp(home: syncMenuItem));  

      // Verify that AppMenuItem was built with the correct properties  
      expect(find.byType(AppMenuItem), findsOneWidget);  
      expect(tester.widget<AppMenuItem>(find.byType(AppMenuItem)).permissionKey, 'sync');  
      expect(tester.widget<AppMenuItem>(find.byType(AppMenuItem)).icon, Icons.sync);  
      expect(tester.widget<AppMenuItem>(find.byType(AppMenuItem)).title, 'Sync Item');  
      expect(tester.widget<AppMenuItem>(find.byType(AppMenuItem)).routeName, '/sync');  
    });  
  });  
}
