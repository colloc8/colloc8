/* 
 * Copyright (C) 2026 [The Organisation]  
 * This file is subject to the license agreement found in the   
 * root of this project in the file: license.md  
 */  

import 'package:flutter_test/flutter_test.dart';  
import 'package:core/core/apps/user/user_ai.dart';
import 'package:core/interfaces/ai_app_interface.dart';  
import 'package:core/core/apps/user/user_ai.dart';
import 'package:core/apps/user/user_ai.dart';  
import 'package:core/core/apps/user/user_ai.dart';

void main() {  
  group('UsersAi', () {  
    late UsersAi usersAi;  

    setUp(() {  
      usersAi = UsersAi();  
    });  

    test('setData updates files when type is "files"', () {  
      /// Verifies that setData updates the _files list when type is "files".  
      usersAi.setData('files', ['file1.txt', 'file2.txt']);  
      expect(usersAi._files, equals(['file1.txt', 'file2.txt']));  
    });  

    test('setData updates directories when type is "directories"', () {  
      /// Verifies that setData updates the _directories list when type is "directories".  
      usersAi.setData('directories', ['dir1', 'dir2']);  
      expect(usersAi._directories, equals(['dir1', 'dir2']));  
    });  

    test('run returns data for valid command "/user-files"', () {  
      /// Verifies that run returns the correct data for the "/user-files" command.  
      usersAi.setData('files', ['file1.txt', 'file2.txt']);  
      final result = usersAi.run('/user-files');  
      expect(result, equals('The user wants to see the file list. Here is the data:
file1.txt
file2.txt'));  
    });  

    test('run returns data for valid command "/user-dir"', () {  
      /// Verifies that run returns the correct data for the "/user-dir" command.  
      usersAi.setData('directories', ['dir1', 'dir2']);  
      final result = usersAi.run('/user-dir');  
      expect(result, equals('The user wants to see the directory list. Here is the data:
dir1
dir2'));  
    });  

    test('run returns null for invalid command', () {  
      /// Verifies that run returns null for an invalid command.  
      final result = usersAi.run('/invalid-command');  
      expect(result, isNull);  
    });  

    test('commands contains expected entries', () {  
      /// Verifies that the commands map contains the expected entries.  
      expect(usersAi.commands.containsKey('/user-files'), isTrue);  
      expect(usersAi.commands.containsKey('/user-dir'), isTrue);  
    });  
  });  
}
