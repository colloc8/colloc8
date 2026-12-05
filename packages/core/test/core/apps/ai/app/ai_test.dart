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
import 'package:animated_tree_view/animated_tree_view.dart';  
import 'package:flutter/widgets.dart';
import 'package:core/core/apps/ai/app/ai.dart';  
import 'package:flutter/widgets.dart';
import 'package:core/registry/app.dart';  
import 'package:flutter/widgets.dart';

void main() {  
  group('Ai widget', () {  
    test('renders Scaffold with AppBar and Drawer', () async {  
      /// Verifies that the Ai widget renders a Scaffold with an AppBar and Drawer.  
      final tester = await tester.pumpWidget(MaterialApp(home: Ai()));  
      expect(find.byType(Scaffold), findsOneWidget);  
      expect(find.byType(AppBar), findsOneWidget);  
      expect(find.byType(Drawer), findsOneWidget);  
    });  

    test('adds new chat session when _addNewChat is called', () async {  
      /// Verifies that calling _addNewChat adds a new chat session.  
      final tester = await tester.pumpWidget(MaterialApp(home: Ai()));  
      expect(find.text("CHATS"), findsOneWidget);  
      expect(find.byIcon(Icons.add_comment_outlined), findsOneWidget);  

      // Simulate adding a new chat  
      await tester.tap(find.byIcon(Icons.add_comment_outlined));  
      await tester.pumpAndSettle();  

      expect(find.text("Chat 2"), findsOneWidget);  
    });  

    test('handles submitted text and adds AI response', () async {  
      /// Verifies that submitting text triggers the AI response.  
      final tester = await tester.pumpWidget(MaterialApp(home: Ai()));  
      expect(find.text("CHATS"), findsOneWidget);  

      // Simulate adding a new chat  
      await tester.tap(find.byIcon(Icons.add_comment_outlined));  
      await tester.pumpAndSettle();  

      // Enter text and submit  
      final textField = find.byType(TextField).first;  
      await tester.enterText(textField, "Hello AI");  
      await tester.press(find.byIcon(Icons.send));  
      await tester.pumpAndSettle();  

      expect(find.text("Hello! How can I assist you today?"), findsOneWidget);  
    });  

    test('displays error message on AI request failure', () async {  
      /// Verifies that an error message is displayed on AI request failure.  
      final tester = await tester.pumpWidget(MaterialApp(home: Ai()));  
      expect(find.text("CHATS"), findsOneWidget);  

      // Simulate adding a new chat  
      await tester.tap(find.byIcon(Icons.add_comment_outlined));  
      await tester.pumpAndSettle();  

      // Enter text and submit  
      final textField = find.byType(TextField).first;  
      await tester.enterText(textField, "Error");  
      await tester.press(find.byIcon(Icons.send));  
      await tester.pumpAndSettle();  

      expect(find.text("An error occurred: Error"), findsOneWidget);  
    });  
  });  
}
