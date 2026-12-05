/* 
 * Copyright (C) 2026 [The Organisation]  
 * This file is subject to the license agreement found in the  
 * root of this project in the file: license.md  
 */  

import 'package:flutter/material.dart';  
import 'package:core/core/apps/user/menu/login_menu_item.dart';
import 'package:flutter/widgets.dart';
import 'package:core/core/apps/user/menu/login_menu_item.dart';
import 'package:flutter_test/flutter_test.dart';  
import 'package:core/core/apps/user/menu/login_menu_item.dart';
import 'package:flutter/widgets.dart';
import 'package:core/core/apps/user/menu/login_menu_item.dart';
import 'package:material_ui/material_ui.dart';  
import 'package:core/core/apps/user/menu/login_menu_item.dart';
import 'package:flutter/widgets.dart';
import 'package:core/core/apps/user/menu/login_menu_item.dart';
import 'package:core/services/authentication.dart';  
import 'package:core/core/apps/user/menu/login_menu_item.dart';
import 'package:flutter/widgets.dart';
import 'package:core/core/apps/user/menu/login_menu_item.dart';
import 'package:core/registry/app.dart';  
import 'package:core/core/apps/user/menu/login_menu_item.dart';
import 'package:flutter/widgets.dart';
import 'package:core/core/apps/user/menu/login_menu_item.dart';
import 'package:core/login_menu_item.dart';;  
import 'package:core/core/apps/user/menu/login_menu_item.dart';
import 'package:flutter/widgets.dart';
import 'package:core/core/apps/user/menu/login_menu_item.dart';

void main() {  
  group('LoginMenuItem', () {  
    test('renders LoginForm when user is not authenticated', () async {  
      /// Verifies that the widget renders LoginForm when the user is not authenticated.  
      final app = MaterialApp(home: LoginMenuItem(labels: {}));  
      await tester.pumpWidget(app);  
      expect(find.byType(LoginForm), findsOneWidget);  
    });  

    test('renders UserSessionView when user is authenticated', () async {  
      /// Verifies that the widget renders UserSessionView when the user is authenticated.  
      Authentication().mockUser = true;  
      final app = MaterialApp(home: LoginMenuItem(labels: {}));  
      await tester.pumpWidget(app);  
      expect(find.byType(UserSessionView), findsOneWidget);  
    });  

    test('calls _handleLogin on login button press', () async {  
      /// Verifies that the _handleLogin method is called when the login button is pressed.  
      Authentication().mockUser = false;  
      final app = MaterialApp(home: LoginMenuItem(labels: {}));  
      await tester.pumpWidget(app);  
      await tester.tap(find.byType(ElevatedButton));  
      expect(Authentication().signInCalled, true);  
    });  

    test('calls _handleLogout on logout button press', () async {  
      /// Verifies that the _handleLogout method is called when the logout button is pressed.  
      Authentication().mockUser = true;  
      final app = MaterialApp(home: LoginMenuItem(labels: {}));  
      await tester.pumpWidget(app);  
      await tester.tap(find.byType(ElevatedButton).last);  
      expect(Authentication().logoutCalled, true);  
    });  

    test('disposes controllers on dispose', () {  
      /// Verifies that the TextEditingController instances are disposed when the widget is disposed.  
      final loginMenuItem = LoginMenuItem(labels: {});  
      loginMenuItem.dispose();  
      expect(loginMenuItem._userController.hasClients, false);  
      expect(loginMenuItem._passController.hasClients, false);  
    });  
  });  
}
