/* 
 * Copyright (C) 2026 [The Organisation]  
 * This file is subject to the license agreement found in the  
 * root of this project in the file: license.md  
 */  

import 'package:flutter/material.dart';  
import 'package:core/core/apps/user/settings/id.dart';
import 'package:flutter/widgets.dart';
import 'package:core/core/apps/user/settings/id.dart';
import 'package:flutter_test/flutter_test.dart';  
import 'package:core/core/apps/user/settings/id.dart';
import 'package:flutter/widgets.dart';
import 'package:core/core/apps/user/settings/id.dart';
import 'package:material_ui/material_ui.dart';  
import 'package:core/core/apps/user/settings/id.dart';
import 'package:flutter/widgets.dart';
import 'package:core/core/apps/user/settings/id.dart';
import 'package:core/registry/app.dart';  
import 'package:core/core/apps/user/settings/id.dart';
import 'package:flutter/widgets.dart';
import 'package:core/core/apps/user/settings/id.dart';

void main() {  
  group('Id widget', () {  
    test('renders ListTile with fingerprint icon and user ID', () {  
      /// Verifies that the Id widget renders a ListTile with the correct icon and user ID.  
      final labels = {'user': {'id': {'title': 'User ID', 'id': '12345', 'profile': 'Profile 1'}}};  
      final config = MockConfig();  
      config.session.id = 'session123';  

      final widget = MaterialApp(  
        home: Scaffold(  
          body: Id(),  
        ),  
      );  

      await tester.pumpWidget(widget);  

      expect(find.byIcon(Icons.fingerprint), findsOneWidget);  
      expect(find.text('User ID 12345'), findsOneWidget);  
      expect(find.text('Profile 1 session123'), findsOneWidget);  
    });  

    test('renders ListTile with default values if labels are null', () {  
      /// Verifies that the Id widget renders a ListTile with default values if labels are null.  
      final config = MockConfig();  
      config.session.id = 'session123';  

      final widget = MaterialApp(  
        home: Scaffold(  
          body: Id(),  
        ),  
      );  

      await tester.pumpWidget(widget);  

      expect(find.byIcon(Icons.fingerprint), findsOneWidget);  
      expect(find.text(''), findsOneWidget);  
      expect(find.text('session123 session123'), findsOneWidget);  
    });  
  });  
}  

class MockConfig implements Config {  
  Map<String, dynamic> _data = {};  

  @override  
  Map<String, dynamic> get data => _data;  

  @override  
  void setData(Map<String, dynamic> newData) {  
    _data = newData;  
  }  

  @override  
  Stream<Map<String, dynamic>> watch() {  
    return Stream.value(_data);  
  }

  Session get session => MockSession();

}

class MockSession {
  String id = 'default_session';
}
