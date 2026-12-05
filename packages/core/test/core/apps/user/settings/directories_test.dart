/* 
 * Copyright (C) 2026 [The Organisation]  
 * This file is subject to the license agreement found in the  
 * root of this project in the file: license.md  
 */  

import 'package:flutter/material.dart';  
import 'package:core/core/apps/user/settings/directories.dart';
import 'package:flutter/widgets.dart';
import 'package:core/core/apps/user/settings/directories.dart';
import 'package:flutter_test/flutter_test.dart';  
import 'package:core/core/apps/user/settings/directories.dart';
import 'package:flutter/widgets.dart';
import 'package:core/core/apps/user/settings/directories.dart';
import 'package:material_ui/material_ui.dart';  
import 'package:core/core/apps/user/settings/directories.dart';
import 'package:flutter/widgets.dart';
import 'package:core/core/apps/user/settings/directories.dart';
import 'package:file_picker/file_picker.dart';  
import 'package:core/core/apps/user/settings/directories.dart';
import 'package:flutter/widgets.dart';
import 'package:core/core/apps/user/settings/directories.dart';
import 'package:core/registry/app.dart';  
import 'package:core/core/apps/user/settings/directories.dart';
import 'package:flutter/widgets.dart';
import 'package:core/core/apps/user/settings/directories.dart';
import 'package:core/registry/configuration.dart';  
import 'package:core/core/apps/user/settings/directories.dart';
import 'package:flutter/widgets.dart';
import 'package:core/core/apps/user/settings/directories.dart';

void main() {  
  group('Directories', () {  
    testWidgets('renders loading indicator when config is empty', (WidgetTester tester) async {  
      /// Verifies that the widget shows a CircularProgressIndicator when config is empty.  
      await tester.pumpWidget(MaterialApp(home: Directories()));  
      expect(find.byType(CircularProgressIndicator), findsOneWidget);  
    });  

    testWidgets('renders ListTile with loading text when appDataList is empty', (WidgetTester tester) async {  
      /// Verifies that the widget shows a ListTile with "Loading directory settings..." when appDataList is empty.  
      final config = Configuration();  
      config.appConfigList = [];  
      await tester.pumpWidget(MaterialApp(home: Directories()));  
      expect(find.text("Loading directory settings..."), findsOneWidget);  
    });  

    testWidgets('renders tiles for each directory', (WidgetTester tester) async {  
      /// Verifies that the widget renders a tile for each directory.  
      final config = Configuration();  
      config.appConfigList = [  
        {  
          'local': {  
            'user': {  
              'settings': {  
                'directories': {  
                  'documents': '/path/to/documents',  
                  'music': '/path/to/music',  
                  'pictures': '/path/to/pictures',  
                  'videos': '/path/to/videos',  
                },  
              },  
            },  
          },  
        },  
      ];  
      await tester.pumpWidget(MaterialApp(home: Directories()));  
      expect(find.byIcon(Icons.description), findsOneWidget);  
      expect(find.byIcon(Icons.audiotrack), findsOneWidget);  
      expect(find.byIcon(Icons.image), findsOneWidget);  
      expect(find.byIcon(Icons.video_library), findsOneWidget);  
    });  

    testWidgets('calls _pick method when tile is tapped', (WidgetTester tester) async {  
      /// Verifies that the _pick method is called when a tile is tapped.  
      final config = Configuration();  
      config.appConfigList = [  
        {  
          'local': {  
            'user': {  
              'settings': {  
                'directories': {  
                  'documents': '/path/to/documents',  
                },  
              },  
            },  
          },  
        },  
      ];  
      await tester.pumpWidget(MaterialApp(home: Directories()));  
      await tester.tap(find.byIcon(Icons.description));  
      expect(FilePicker.pickDirectory, calledOnce);  
    });  
  });  
}
