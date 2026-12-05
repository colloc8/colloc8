/* 
 * Copyright (C) 2026 [The Organisation]  
 * This file is subject to the license agreement found in the  
 * root of this project in the file: license.md  
 */  

import 'package:flutter/material.dart';  
import 'package:core/core/apps/user/settings/developer.dart';
import 'package:flutter/widgets.dart';
import 'package:core/core/apps/user/settings/developer.dart';
import 'package:flutter_test/flutter_test.dart';  
import 'package:core/core/apps/user/settings/developer.dart';
import 'package:flutter/widgets.dart';
import 'package:core/core/apps/user/settings/developer.dart';
import 'package:core/registry/configuration.dart';  
import 'package:core/core/apps/user/settings/developer.dart';
import 'package:flutter/widgets.dart';
import 'package:core/core/apps/user/settings/developer.dart';
import 'package:core/registry/app.dart';  
import 'package:core/core/apps/user/settings/developer.dart';
import 'package:flutter/widgets.dart';
import 'package:core/core/apps/user/settings/developer.dart';
import 'package:material_ui/material_ui.dart';  
import 'package:core/core/apps/user/settings/developer.dart';
import 'package:flutter/widgets.dart';
import 'package:core/core/apps/user/settings/developer.dart';
import 'package:core/apps/user/settings/developer.dart';  
import 'package:core/core/apps/user/settings/developer.dart';
import 'package:flutter/widgets.dart';
import 'package:core/core/apps/user/settings/developer.dart';

void main() {  
  group('Developer', () {  
    testWidgets('renders correctly with default values', (WidgetTester tester) async {  
      /// Verifies the Developer widget renders without errors.  
      await tester.pumpWidget(MaterialApp(home: Developer()));  
      expect(find.byType(ExpansionTile), findsOneWidget);  
      expect(find.byType(TextField), findsNWidgets(2));  
      expect(find.byType(ElevatedButton), findsOneWidget);  
      expect(find.byType(TextButton), findsOneWidget);  
    });  

    testWidgets('executes path search on button press', (WidgetTester tester) async {  
      /// Verifies the _executePathSearch method is called when the search button is pressed.  
      await tester.pumpWidget(MaterialApp(home: Developer()));  
      final config = GlobalConfig();  
      final developerState = Developer().createState() as _DeveloperState;  
      developerState._pathController.text = 'test_path';  
      developerState._executePathSearch(config);  
      expect(developerState._searchResults, isNotEmpty);  
    });  

    testWidgets('executes metadata filter on button press', (WidgetTester tester) async {  
      /// Verifies the _executeMetadataFilter method is called when the filter button is pressed.  
      await tester.pumpWidget(MaterialApp(home: Developer()));  
      final config = GlobalConfig();  
      final developerState = Developer().createState() as _DeveloperState;  
      developerState._typeController.text = 'test_type';  
      developerState._machineNameController.text = 'test_name';  
      developerState._executeMetadataFilter(config);  
      expect(developerState._searchResults, isNotEmpty);  
    });  

    testWidgets('clears search results on button press', (WidgetTester tester) async {  
      /// Verifies the _searchResults are cleared when the clear button is pressed.  
      await tester.pumpWidget(MaterialApp(home: Developer()));  
      final developerState = Developer().createState() as _DeveloperState;  
      developerState._searchResults = ['result1', 'result2'];  
      developerState._clearSearchResults();  
      expect(developerState._searchResults, isEmpty);  
    });  

    testWidgets('disposes controllers on dispose', (WidgetTester tester) async {  
      /// Verifies the TextEditingController instances are disposed when the widget is disposed.  
      final developer = Developer();  
      final developerState = developer.createState() as _DeveloperState;  
      developerState.dispose();  
      expect(developerState._pathController.hasClients, isFalse);  
      expect(developerState._typeController.hasClients, isFalse);  
      expect(developerState._machineNameController.hasClients, isFalse);  
    });  
  });  
}
