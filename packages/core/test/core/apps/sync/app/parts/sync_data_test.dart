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
import 'package:core/core/apps/sync/app/parts/sync_data.dart';  
import 'package:flutter/widgets.dart';

void main() {  
  group('SyncData', () {  
    test('renders a button with the correct label and icon when not syncing', () {  
      /// Verifies that the widget renders an ElevatedButton with the correct label and icon when not syncing.  
      final widget = SyncData();  
      expect(widget, isA<ElevatedButton>());  
      expect(find.text('Sync to the cloud'), findsOneWidget);  
      expect(find.byIcon(Icons.sync), findsOneWidget);  
    });  

    test('renders a button with a CircularProgressIndicator when syncing', () {  
      /// Verifies that the widget renders an ElevatedButton with a CircularProgressIndicator when syncing.  
      final widget = SyncData();  
      widget._syncing = true;  
      expect(widget, isA<ElevatedButton>());  
      expect(find.byIcon(Icons.sync), findsNothing);  
      expect(find.byType(CircularProgressIndicator), findsOneWidget);  
    });  

    test('calls the onSync callback when pressed and not syncing', () {  
      /// Verifies that the widget calls the onSync callback when pressed and not syncing.  
      final onSync = () {};  
      final widget = SyncData(onSync: onSync);  
      await tester.pumpWidget(MaterialApp(home: widget));  
      await tester.tap(find.text('Sync to the cloud'));  
      verify(onSync).called();  
    });  

    test('does not call the onSync callback when pressed and syncing', () {  
      /// Verifies that the widget does not call the onSync callback when pressed and syncing.  
      final onSync = () {};  
      final widget = SyncData(onSync: onSync);  
      widget._syncing = true;  
      await tester.pumpWidget(MaterialApp(home: widget));  
      await tester.tap(find.text('Sync to the cloud'));  
      verifyNever(onSync).called();  
    });  

    test('displays a SnackBar when sync completes successfully', () {  
      /// Verifies that the widget displays a SnackBar when sync completes successfully.  
      final widget = SyncData();  
      await tester.pumpWidget(MaterialApp(home: widget));  
      widget._handleSync();  
      await tester.pumpAndSettle(const Duration(seconds: 2));  
      expect(find.text('Sync completed!'), findsOneWidget);  
    });  

    test('displays a SnackBar with an error message when sync fails', () {  
      /// Verifies that the widget displays a SnackBar with an error message when sync fails.  
      final widget = SyncData();  
      await tester.pumpWidget(MaterialApp(home: widget));  
      widget._handleSync().catchError((e) {});  
      await tester.pumpAndSettle(const Duration(seconds: 2));  
      expect(find.text('Sync failed: null'), findsOneWidget);  
    });  
  });  
}
