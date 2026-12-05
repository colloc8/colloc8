/* 
 * Copyright (C) 2026 [The Organisation]  
 * This file is subject to the license agreement found in the  
 * root of this project in the file: license.md  
 */  

import 'package:flutter/material.dart';  
import 'package:core/core/apps/sync/app/parts/backup_restore.dart';
import 'package:flutter/widgets.dart';
import 'package:core/core/apps/sync/app/parts/backup_restore.dart';
import 'package:flutter_test/flutter_test.dart';  
import 'package:core/core/apps/sync/app/parts/backup_restore.dart';
import 'package:flutter/widgets.dart';
import 'package:core/core/apps/sync/app/parts/backup_restore.dart';
import 'package:core/registry/app.dart';  
import 'package:core/core/apps/sync/app/parts/backup_restore.dart';
import 'package:flutter/widgets.dart';
import 'package:core/core/apps/sync/app/parts/backup_restore.dart';
import 'package:core/services/data/backup/manage_backup.dart';  
import 'package:core/core/apps/sync/app/parts/backup_restore.dart';
import 'package:flutter/widgets.dart';
import 'package:core/core/apps/sync/app/parts/backup_restore.dart';
import 'package:material_ui/material_ui.dart';  
import 'package:core/core/apps/sync/app/parts/backup_restore.dart';
import 'package:flutter/widgets.dart';
import 'package:core/core/apps/sync/app/parts/backup_restore.dart';
import '../../../../../core/apps/sync/app/parts/backup_restore.dart';  
import 'package:core/core/apps/sync/app/parts/backup_restore.dart';
import 'package:flutter/widgets.dart';
import 'package:core/core/apps/sync/app/parts/backup_restore.dart';

void main() {  
  group('BackupRestore', () {  
    testWidgets('renders loading indicator when fetching backups', (WidgetTester tester) async {  
      /// Verifies that the widget shows a loading indicator while fetching backups.  
      final mockManageBackup = MockManageBackup();  
      when(mockManageBackup.listBackupKeys()).thenAnswer((_) => Future.value([]));  

      await tester.pumpWidget(MaterialApp(  
        home: Scaffold(  
          body: BackupRestore(),  
        ),  
      ));  

      expect(find.byType(CircularProgressIndicator), findsOneWidget);  
    });  

    testWidgets('renders error message when fetching backups fails', (WidgetTester tester) async {  
      /// Verifies that the widget shows an error message if fetching backups fails.  
      final mockManageBackup = MockManageBackup();  
      when(mockManageBackup.listBackupKeys()).thenThrow(Exception('Failed to fetch backups'));  

      await tester.pumpWidget(MaterialApp(  
        home: Scaffold(  
          body: BackupRestore(),  
        ),  
      ));  

      expect(find.text('Error accessing local backups: Failed to fetch backups'), findsOneWidget);  
    });  

    testWidgets('renders no backups message when no backups are found', (WidgetTester tester) async {  
      /// Verifies that the widget shows a message when no backups are found.  
      final mockManageBackup = MockManageBackup();  
      when(mockManageBackup.listBackupKeys()).thenAnswer((_) => Future.value([]));  

      await tester.pumpWidget(MaterialApp(  
        home: Scaffold(  
          body: BackupRestore(),  
        ),  
      ));  

      expect(find.text('No local .zip backups found in this profile.'), findsOneWidget);  
    });  

    testWidgets('calls onRestore when a backup is restored', (WidgetTester tester) async {  
      /// Verifies that the widget calls onRestore when a backup is restored.  
      final mockManageBackup = MockManageBackup();  
      final onRestoreCalled = Completer<void>();  
      await tester.pumpWidget(MaterialApp(  
        home: Scaffold(  
          body: BackupRestore(onRestore: (backupName) => onRestoreCalled.complete()),  
        ),  
      ));  

      // Simulate tapping the restore button for a backup named 'test_backup'  
      final backupItem = find.text('test_backup');  
      await tester.tapAt(backupItem.center);  

      expect(await onRestoreCalled.future, completes);  
    });  
  });  
}

class MockManageBackup extends Mock implements ManageBackup {}
