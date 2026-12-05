/* 
 * Copyright (C) 2026 [The Organisation]  
 * This file is subject to the license agreement found in the   
 * root of this project in the file: license.md  
 */  

import 'package:flutter/material.dart';  
import 'package:core/core/apps/sync/app/parts/backup_create.dart';
import 'package:flutter/widgets.dart';
import 'package:core/core/apps/sync/app/parts/backup_create.dart';
import 'package:flutter_test/flutter_test.dart';  
import 'package:core/core/apps/sync/app/parts/backup_create.dart';
import 'package:flutter/widgets.dart';
import 'package:core/core/apps/sync/app/parts/backup_create.dart';
import 'package:material_ui/material_ui.dart';  
import 'package:core/core/apps/sync/app/parts/backup_create.dart';
import 'package:flutter/widgets.dart';
import 'package:core/core/apps/sync/app/parts/backup_create.dart';
import 'package:core/registry/app.dart';  
import 'package:core/core/apps/sync/app/parts/backup_create.dart';
import 'package:flutter/widgets.dart';
import 'package:core/core/apps/sync/app/parts/backup_create.dart';
import 'package:core/services/data/backup/create_backup.dart';  
import 'package:core/core/apps/sync/app/parts/backup_create.dart';
import 'package:flutter/widgets.dart';
import 'package:core/core/apps/sync/app/parts/backup_create.dart';
import '../../../../../lib/core/apps/sync/app/parts/backup_create.dart';  
import 'package:core/core/apps/sync/app/parts/backup_create.dart';
import 'package:flutter/widgets.dart';
import 'package:core/core/apps/sync/app/parts/backup_create.dart';

void main() {  
  group('BackupCreate', () {  
    test('renders an ElevatedButton with the correct icon and label', () {  
      /// Verifies that BackupCreate renders a button with the expected icon and label.  
      final widget = MaterialApp(  
        home: Scaffold(  
          body: BackupCreate(),  
        ),  
      );  

      expect(find.byIcon(Icons.backup), findsOneWidget);  
      expect(find.text('Create Backup'), findsOneWidget);  
    });  

    test('calls _handleBackup when the button is pressed', () {  
      /// Verifies that pressing the button calls the _handleBackup method.  
      final key = UniqueKey();  
      final widget = MaterialApp(  
        home: Scaffold(  
          body: BackupCreate(key: key),  
        ),  
      );  

      await tester.pumpWidget(widget);  
      await tester.tap(find.byIcon(Icons.backup));  
      await tester.pumpAndSettle();  

      expect(find.text('Error: No Profile ID found.'), findsNothing);  
    });  

    test('displays a SnackBar with the backup path on success', () async {  
      /// Verifies that a successful backup creates a SnackBar with the backup path.  
      final key = UniqueKey();  
      final mockCreateBackup = MockCreateBackup();  
      when(mockCreateBackup.create()).thenAnswer((_) async => '/path/to/backup');  

      final widget = MaterialApp(  
        home: Scaffold(  
          body: BackupCreate(key: key, onSuccess: () {}),  
        ),  
      );  

      await tester.pumpWidget(widget);  
      await tester.tap(find.byIcon(Icons.backup));  
      await tester.pumpAndSettle();  

      expect(find.text('Backup created at: /path/to/backup'), findsOneWidget);  
    });  

    test('displays a red SnackBar on failure', () async {  
      /// Verifies that a failed backup creates a red SnackBar with the error message.  
      final key = UniqueKey();  
      final mockCreateBackup = MockCreateBackup();  
      when(mockCreateBackup.create()).thenThrow(Exception('Error creating backup'));  

      final widget = MaterialApp(  
        home: Scaffold(  
          body: BackupCreate(key: key, onSuccess: () {}),  
        ),  
      );  

      await tester.pumpWidget(widget);  
      await tester.tap(find.byIcon(Icons.backup));  
      await tester.pumpAndSettle();  

      expect(find.text('Failed to create backup: Error creating backup'), findsOneWidget);  
    });  
  });  
}

class MockCreateBackup extends Mock implements CreateBackup {}
