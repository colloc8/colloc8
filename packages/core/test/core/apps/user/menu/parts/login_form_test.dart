/* 
 * Copyright (C) 2026 [The Organisation]  
 * This file is subject to the license agreement found in the   
 * root of this project in the file: license.md  
 */  

import 'package:flutter/material.dart';  
import 'package:core/core/apps/user/menu/parts/login_form.dart';
import 'package:flutter/widgets.dart';
import 'package:core/core/apps/user/menu/parts/login_form.dart';
import 'package:flutter_test/flutter_test.dart';  
import 'package:core/core/apps/user/menu/parts/login_form.dart';
import 'package:flutter/widgets.dart';
import 'package:core/core/apps/user/menu/parts/login_form.dart';
import 'package:material_ui/material_ui.dart';  
import 'package:core/core/apps/user/menu/parts/login_form.dart';
import 'package:flutter/widgets.dart';
import 'package:core/core/apps/user/menu/parts/login_form.dart';
import '../../../../../registry/app.dart';  
import 'package:core/core/apps/user/menu/parts/login_form.dart';
import 'package:flutter/widgets.dart';
import 'package:core/core/apps/user/menu/parts/login_form.dart';
import 'package:core/lib/login_form.dart';;  
import 'package:core/core/apps/user/menu/parts/login_form.dart';
import 'package:flutter/widgets.dart';
import 'package:core/core/apps/user/menu/parts/login_form.dart';

void main() {  
  group('LoginForm', () {  
    test('renders TextField for username with correct decoration', () {  
      /// Verifies that the LoginForm renders a TextField for username with the correct decoration.  
      final userController = TextEditingController();  
      final passController = TextEditingController();  
      final isLoading = false;  
      final onLogin = () {};  

      Widget buildLoginForm() => MaterialApp(  
        home: Scaffold(  
          body: LoginForm(  
            userController: userController,  
            passController: passController,  
            isLoading: isLoading,  
            onLogin: onLogin,  
          ),  
        ),  
      );  

      final tester = await tester.pumpWidget(buildLoginForm());  
      expect(find.byType(TextField), findsOneWidget);  
      final textField = tester.widget<TextField>(find.byType(TextField));  
      expect(textField.decoration.labelText, 'Username');  
    });  

    test('renders TextField for password with correct decoration', () {  
      /// Verifies that the LoginForm renders a TextField for password with the correct decoration.  
      final userController = TextEditingController();  
      final passController = TextEditingController();  
      final isLoading = false;  
      final onLogin = () {};  

      Widget buildLoginForm() => MaterialApp(  
        home: Scaffold(  
          body: LoginForm(  
            userController: userController,  
            passController: passController,  
            isLoading: isLoading,  
            onLogin: onLogin,  
          ),  
        ),  
      );  

      final tester = await tester.pumpWidget(buildLoginForm());  
      expect(find.byType(TextField), findsNOf(2));  
      final passwordField = tester.widget<TextField>(find.byKey(Key('password')));  
      expect(passwordField.decoration.labelText, 'Password');  
    });  

    test('renders ElevatedButton with correct text and onPressed', () {  
      /// Verifies that the LoginForm renders an ElevatedButton with the correct text and onPressed behavior.  
      final userController = TextEditingController();  
      final passController = TextEditingController();  
      final isLoading = false;  
      final onLogin = () {};  

      Widget buildLoginForm() => MaterialApp(  
        home: Scaffold(  
          body: LoginForm(  
            userController: userController,  
            passController: passController,  
            isLoading: isLoading,  
            onLogin: onLogin,  
          ),  
        ),  
      );  

      final tester = await tester.pumpWidget(buildLoginForm());  
      expect(find.byType(ElevatedButton), findsOneWidget);  
      final button = tester.widget<ElevatedButton>(find.byType(ElevatedButton));  
      expect(button.child, isA<Text>());  
      expect((button.child as Text).data, 'Login');  
      expect(button.onPressed, onLogin);  
    });  

    test('disables ElevatedButton when isLoading is true', () {  
      /// Verifies that the LoginForm disables the ElevatedButton when isLoading is true.  
      final userController = TextEditingController();  
      final passController = TextEditingController();  
      final isLoading = true;  
      final onLogin = () {};  

      Widget buildLoginForm() => MaterialApp(  
        home: Scaffold(  
          body: LoginForm(  
            userController: userController,  
            passController: passController,  
            isLoading: isLoading,  
            onLogin: onLogin,  
          ),  
        ),  
      );  

      final tester = await tester.pumpWidget(buildLoginForm());  
      expect(find.byType(ElevatedButton), findsOneWidget);  
      final button = tester.widget<ElevatedButton>(find.byType(ElevatedButton));  
      expect(button.onPressed, isNull);  
    });  
  });  
}
