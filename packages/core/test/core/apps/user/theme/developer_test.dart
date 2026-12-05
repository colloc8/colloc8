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
import 'package:core/core/apps/user/theme/developer.dart';  
import 'package:flutter/widgets.dart';

void main() {  
  group('DeveloperThemeExtension', () {  
    test('DeveloperThemeExtension.fromConfig creates a valid instance', () {  
      /// Verifies that DeveloperThemeExtension.fromConfig correctly parses the configuration map.  
      final config = {  
        'codeColor': 0xFF00FF00,  
        'codeFontFamily': 'Courier New',  
        'codeFontSize': 14.0,  
        'containerColor': 0xFFFF0000,  
        'headerIconColor': 0xFF0000FF,  
        'subHeaderFontSize': 16.0,  
        'subHeaderColor': 0xFFFFFF00,  
        'emptyTextColor': 0xFF808080,  
        'rawConfigFontSize': 12.0,  
        'rawConfigColor': 0xFF00FFFF,  
      };  
      final theme = DeveloperThemeExtension.fromConfig(config);  
      expect(theme.codeStyle?.color, Color(0xFF00FF00));  
      expect(theme.codeStyle?.fontFamily, 'Courier New');  
      expect(theme.codeStyle?.fontSize, 14.0);  
      expect(theme.codeContainerDecoration?.color, Color(0xFFFF0000));  
      expect(theme.headerIconColor, Color(0xFF0000FF));  
      expect(theme.subHeaderStyle?.fontSize, 16.0);  
      expect(theme.subHeaderStyle?.color, Color(0xFFFFFF00));  
      expect(theme.emptyTextStyle?.color, Color(0xFF808080));  
      expect(theme.rawConfigStyle?.fontSize, 12.0);  
      expect(theme.rawConfigStyle?.color, Color(0xFF00FFFF));  
    });  

    test('DeveloperThemeExtension.copyWith returns a new instance with updated properties', () {  
      /// Verifies that DeveloperThemeExtension.copyWith creates a new instance with updated properties.  
      final original = DeveloperThemeExtension.fromConfig({  
        'codeColor': 0xFF00FF00,  
        'codeFontFamily': 'Courier New',  
        'codeFontSize': 14.0,  
        'containerColor': 0xFFFF0000,  
        'headerIconColor': 0xFF0000FF,  
        'subHeaderFontSize': 16.0,  
        'subHeaderColor': 0xFFFFFF00,  
        'emptyTextColor': 0xFF808080,  
        'rawConfigFontSize': 12.0,  
        'rawConfigColor': 0xFF00FFFF,  
      });  
      final updated = original.copyWith(codeStyle: TextStyle(color: Color(0xFFFF00FF)));  
      expect(updated.codeStyle?.color, Color(0xFFFF00FF));  
      expect(updated.codeFontFamily, 'Courier New');  
      expect(updated.codeFontSize, 14.0);  
      expect(updated.codeContainerDecoration?.color, Color(0xFFFF0000));  
      expect(updated.headerIconColor, Color(0xFF0000FF));  
      expect(updated.subHeaderStyle?.fontSize, 16.0);  
      expect(updated.subHeaderStyle?.color, Color(0xFFFFFF00));  
      expect(updated.emptyTextStyle?.color, Color(0xFF808080));  
      expect(updated.rawConfigStyle?.fontSize, 12.0);  
      expect(updated.rawConfigStyle?.color, Color(0xFF00FFFF));  
    });  

    test('DeveloperThemeExtension.lerp interpolates between two instances', () {  
      /// Verifies that DeveloperThemeExtension.lerp correctly interpolates between two instances.  
      final a = DeveloperThemeExtension.fromConfig({  
        'codeColor': 0xFF00FF00,  
        'codeFontFamily': 'Courier New',  
        'codeFontSize': 14.0,  
        'containerColor': 0xFFFF0000,  
        'headerIconColor': 0xFF0000FF,  
        'subHeaderFontSize': 16.0,  
        'subHeaderColor': 0xFFFFFF00,  
        'emptyTextColor': 0xFF808080,  
        'rawConfigFontSize': 12.0,  
        'rawConfigColor': 0xFF00FFFF,  
      });  
      final b = DeveloperThemeExtension.fromConfig({  
        'codeColor': 0xFFFF00FF,  
        'codeFontFamily': 'Arial',  
        'codeFontSize': 16.0,  
        'containerColor': 0xFF00FFFF,  
        'headerIconColor': 0xFFFFFF00,  
        'subHeaderFontSize': 18.0,  
        'subHeaderColor': 0xFF0000FF,  
        'emptyTextColor': 0xFF000000,  
        'rawConfigFontSize': 14.0,  
        'rawConfigColor': 0xFF000000,  
      });  
      final interpolated = a.lerp(b, 0.5);  
      expect(interpolated.codeStyle?.color, Color(0xFFFF7FFF));  
      expect(interpolated.codeFontFamily, 'Arial');  
      expect(interpolated.codeFontSize, 15.0);  
      expect(interpolated.codeContainerDecoration?.color, Color(0xFF80FFFF));  
      expect(interpolated.headerIconColor, Color(0xFFFFFF7F));  
      expect(interpolated.subHeaderStyle?.fontSize, 17.0);  
      expect(interpolated.subHeaderStyle?.color, Color(0xFFFFFF7F));  
      expect(interpolated.emptyTextStyle?.color, Color(0xFF404040));  
      expect(interpolated.rawConfigStyle?.fontSize, 13.0);  
      expect(interpolated.rawConfigStyle?.color, Color(0xFF404040));  
    });  
  });  
}
