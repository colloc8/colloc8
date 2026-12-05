/* 
 * Copyright (C) 2026 [The Organisation]  
 * This file is subject to the license agreement found in the   
 * root of this project in the file: license.md  
 */  

import 'package:flutter/material.dart';  
import 'package:core/core/apps/sync/app/sync.dart';
import 'package:flutter/widgets.dart';
import 'package:core/core/apps/sync/app/sync.dart';
import 'package:flutter_test/flutter_test.dart';  
import 'package:core/core/apps/sync/app/sync.dart';
import 'package:flutter/widgets.dart';
import 'package:core/core/apps/sync/app/sync.dart';
import 'package:material_ui/material_ui.dart';  
import 'package:core/core/apps/sync/app/sync.dart';
import 'package:flutter/widgets.dart';
import 'package:core/core/apps/sync/app/sync.dart';
import 'package:core/registry/app.dart';  
import 'package:core/core/apps/sync/app/sync.dart';
import 'package:flutter/widgets.dart';
import 'package:core/core/apps/sync/app/sync.dart';
import 'package:core/apps/sync/app/sync.dart';  
import 'package:core/core/apps/sync/app/sync.dart';
import 'package:flutter/widgets.dart';
import 'package:core/core/apps/sync/app/sync.dart';

void main() {  
  group('Sync', () {  
    test('Sync widget builds correctly when allowed', () {  
      /// Verifies that the Sync widget builds a Scaffold with expected components when user is allowed.  
      final labels = {'sync': {'title': 'Sync'}};
      final context = TestBuildContext(labels: labels, isAllowed: true);
      final syncWidget = Sync();
      final result = syncWidget.build(context);  

      expect(result, isA<Scaffold>());  
      expect((result as Scaffold).appBar.title, isA<Text>());  
      expect((result.appBar.title as Text).data, 'Sync');  
      expect(result.drawer, isA<AppMenu>());  
      expect(result.body, isA<ListView>());  
    });  

    test('Sync widget shows AccessDenied when not allowed', () {  
      /// Verifies that the Sync widget shows AccessDenied when user is not allowed.  
      final labels = {'sync': {'title': 'Sync'}};
      final context = TestBuildContext(labels: labels, isAllowed: false);
      final syncWidget = Sync();
      final result = syncWidget.build(context);  

      expect(result, isA<AccessDenied>());  
    });  
  });  
}  

class TestBuildContext extends BuildContext {  
  final Map<String, dynamic> labels;  
  final bool isAllowed;  

  TestBuildContext({required this.labels, required this.isAllowed}) : super();  

  @override  
  T? maybeOf<T>() => null;  

  @override  
  T of<T>() => throw UnimplementedError();  

  @override  
  T watch<T>() => throw UnimplementedError();  

  @override  
  bool get mounted => true;  

  @override  
  void setState(VoidCallback fn) {}  

  @override  
  void rebuild() {}  

  @override  
  void dispose() {}  

  @override  
  void didChangeDependencies() {}  

  @override  
  void didUpdateWidget(covariant BuildContext oldWidget) {}  

  @override  
  void didChangeAppLifecycleState(AppLifecycleState state) {}  

  @override  
  void didPopRoute() {}  

  @override  
  void didPushRoute(String route) {}  

  @override  
  void didStartUserInteraction() {}  

  @override  
  void didStopUserInteraction() {}  

  @override  
  void didChangeMode(ModalRouteMode mode) {}  

  @override  
  void didChangeSize(Size size) {}  

  @override  
  void didChangeMetrics() {}  

  @override  
  void didChangePlatformBrightness(PlatformBrightness brightness) {}  

  @override  
  void didChangeLocale(Locale locale) {}  

  @override  
  void didChangeAccessibilityFeatures(AccessibilityFeatures features) {}  

  @override  
  void didChangeTextScaleFactor(TextScaleFactor scale) {}  

  @override  
  void didChangeScreenSize(Size size) {}  

  @override  
  void didChangeDeviceOrientation(DeviceOrientation orientation) {}  

  @override  
  void didChangePlatformBrightness(PlatformBrightness brightness) {}  

  @override  
  void didChangeLocale(Locale locale) {}  

  @override  
  void didChangeAccessibilityFeatures(AccessibilityFeatures features) {}  

  @override  
  void didChangeTextScaleFactor(TextScaleFactor scale) {}  

  @override  
  void didChangeScreenSize(Size size) {}  

  @override  
  void didChangeDeviceOrientation(DeviceOrientation orientation) {}  

  @override  
  void didChangePlatformBrightness(PlatformBrightness brightness) {}  

  @override  
  void didChangeLocale(Locale locale) {}  

  @override  
  void didChangeAccessibilityFeatures(AccessibilityFeatures features) {}  

  @override  
  void didChangeTextScaleFactor(TextScaleFactor scale) {}  

  @override  
  void didChangeScreenSize(Size size) {}  

  @override  
  void didChangeDeviceOrientation(DeviceOrientation orientation) {}  

  @override  
  void didChangePlatformBrightness(PlatformBrightness brightness) {}  

  @override  
  void didChangeLocale(Locale locale) {}  

  @override  
  void didChangeAccessibilityFeatures(AccessibilityFeatures features) {}  

  @override  
  void didChangeTextScaleFactor(TextScaleFactor scale) {}  

  @override  
  void didChangeScreenSize(Size size) {}  

  @override  
  void didChangeDeviceOrientation(DeviceOrientation orientation) {}  

  @override  
  void didChangePlatformBrightness(PlatformBrightness brightness) {}  

  @override  
  void didChangeLocale(Locale locale) {}  

  @override  
  void didChangeAccessibilityFeatures(AccessibilityFeatures features) {}  

  @override  
  void didChangeTextScaleFactor(TextScaleFactor scale) {}  

  @override  
  void didChangeScreenSize(Size size) {}  

  @override  
  void didChangeDeviceOrientation(DeviceOrientation orientation) {}  

  @override  
  void didChangePlatformBrightness(PlatformBrightness brightness) {}  

  @override  
  void didChangeLocale(Locale locale) {}  

  @override  
  void didChangeAccessibilityFeatures(AccessibilityFeatures features) {}  

  @override  
  void didChangeTextScaleFactor(TextScaleFactor scale) {}  

  @override  
  void didChangeScreenSize(Size size) {}  

  @override  
  void didChangeDeviceOrientation(DeviceOrientation orientation) {}  

  @override  
  void didChangePlatformBrightness(PlatformBrightness brightness) {}  

  @override  
  void didChangeLocale(Locale locale) {}  

  @override  
  void didChangeAccessibilityFeatures(AccessibilityFeatures features) {}  

  @override  
  void didChangeTextScaleFactor(TextScaleFactor scale) {}  

  @override  
  void didChangeScreenSize(Size size) {}  

  @override  
  void didChangeDeviceOrientation(DeviceOrientation orientation) {}  

  @override  
  void didChangePlatformBrightness(PlatformBrightness brightness) {}  

  @override  
  void didChangeLocale(Locale locale) {}  

  @override  
  void didChangeAccessibilityFeatures(AccessibilityFeatures features) {}  

  @override  
  void didChangeTextScaleFactor(TextScaleFactor scale) {}  

  @override  
  void didChangeScreenSize(Size size) {}  

  @override  
  void didChangeDeviceOrientation(DeviceOrientation orientation) {}  

  @override  
  void didChangePlatformBrightness(PlatformBrightness brightness) {}  

  @override  
  void didChangeLocale(Locale locale) {}  

  @override  
  void didChangeAccessibilityFeatures(AccessibilityFeatures features) {}  

  @override  
  void didChangeTextScaleFactor(TextScaleFactor scale) {}  

  @override  
  void didChangeScreenSize(Size size) {}  

  @override  
  void didChangeDeviceOrientation(DeviceOrientation orientation) {}  

  @override  
  void didChangePlatformBrightness(PlatformBrightness brightness) {}  

  @override  
  void didChangeLocale(Locale locale) {}  

  @override  
  void didChangeAccessibilityFeatures(AccessibilityFeatures features) {}  

  @override  
  void didChangeTextScaleFactor(TextScaleFactor scale) {}  

  @override  
  void didChangeScreenSize(Size size) {}  

  @override  
  void didChangeDeviceOrientation(DeviceOrientation orientation) {}  

  @override  
  void didChangePlatformBrightness(PlatformBrightness brightness) {}  

  @override  
  void didChangeLocale(Locale locale) {}  

  @override  
  void didChangeAccessibilityFeatures(AccessibilityFeatures features) {}  

  @override  
  void didChangeTextScaleFactor(TextScaleFactor scale) {}  

  @override  
  void didChangeScreenSize(Size size) {}  

  @override  
  void didChangeDeviceOrientation(DeviceOrientation orientation) {}  

  @override  
  void didChangePlatformBrightness(PlatformBrightness brightness) {}  

  @override  
  void didChangeLocale(Locale locale) {}  

  @override  
  void didChangeAccessibilityFeatures(AccessibilityFeatures features) {}  

  @override  
  void didChangeTextScaleFactor(TextScaleFactor scale) {}  

  @override  
  void didChangeScreenSize(Size size) {}  

  @override  
  void didChangeDeviceOrientation(DeviceOrientation orientation) {}  

  @override  
  void didChangePlatformBrightness(PlatformBrightness brightness) {}  

  @override  
  void didChangeLocale(Locale locale) {}  

  @override  
  void didChangeAccessibilityFeatures(AccessibilityFeatures features) {}  

  @override  
  void didChangeTextScaleFactor(TextScaleFactor scale) {}  

  @override  
  void didChangeScreenSize(Size size) {}  

  @override  
  void didChangeDeviceOrientation(DeviceOrientation orientation) {}  

  @override  
  void didChangePlatformBrightness(PlatformBrightness brightness) {}  

  @override  
  void didChangeLocale(Locale locale) {}  

  @override  
  void didChangeAccessibilityFeatures(AccessibilityFeatures features) {}  

  @override  
  void didChangeTextScaleFactor(TextScaleFactor scale) {}  

  @override  
  void didChangeScreenSize(Size size) {}  

  @override  
  void didChangeDeviceOrientation(DeviceOrientation orientation) {}  

  @override  
  void didChangePlatformBrightness(PlatformBrightness brightness) {}  

  @override  
  void didChangeLocale(Locale locale) {}  

  @override  
  void didChangeAccessibilityFeatures(AccessibilityFeatures features) {}  

  @override  
  void didChangeTextScaleFactor(TextScaleFactor scale) {}  

  @override  
  void didChangeScreenSize(Size size) {}  

  @override  
  void didChangeDeviceOrientation(DeviceOrientation orientation) {}  

  @override  
  void didChangePlatformBrightness(PlatformBrightness brightness) {}  

  @override  
  void didChangeLocale(Locale locale) {}  

  @override  
  void didChangeAccessibilityFeatures(AccessibilityFeatures features) {}  

  @override  
  void didChangeTextScaleFactor(TextScaleFactor scale) {}  

  @override  
  void didChangeScreenSize(Size size) {}  

  @override  
  void didChangeDeviceOrientation(DeviceOrientation orientation) {}  

  @override  
  void didChangePlatformBrightness(PlatformBrightness brightness) {}  

  @override  
  void didChangeLocale(Locale locale) {}  

  @override  
  void didChangeAccessibilityFeatures(AccessibilityFeatures features) {}  

  @override  
  void didChangeTextScaleFactor(TextScaleFactor scale) {}  

  @override  
  void didChangeScreenSize(Size size) {}  

  @override  
  void didChangeDeviceOrientation(DeviceOrientation orientation) {}  

  @override  
  void didChangePlatformBrightness(PlatformBrightness brightness) {}  

  @override  
  void didChangeLocale(Locale locale) {}  

  @override  
  void didChangeAccessibilityFeatures(AccessibilityFeatures features) {}  

  @override  
  void didChangeTextScaleFactor(TextScaleFactor scale) {}  

  @override  
  void didChangeScreenSize(Size size) {}  

  @override  
  void didChangeDeviceOrientation(DeviceOrientation orientation) {}  

  @override  
  void didChangePlatformBrightness(PlatformBrightness brightness) {}  

  @override  
  void didChangeLocale(Locale locale) {}  

  @override  
  void didChangeAccessibilityFeatures(AccessibilityFeatures features) {}  

  @override  
  void didChangeTextScaleFactor(TextScaleFactor scale) {}  

  @override  
  void didChangeScreenSize(Size size) {}  

  @override  
  void didChangeDeviceOrientation(DeviceOrientation orientation) {}  

  @override  
  void didChangePlatformBrightness(PlatformBrightness brightness) {}  

  @override  
  void didChangeLocale(Locale locale) {}  

  @override  
  void didChangeAccessibilityFeatures(AccessibilityFeatures features) {}  

  @override  
  void didChangeTextScaleFactor(TextScaleFactor scale) {}  

  @override  
  void didChangeScreenSize(Size size) {}  

  @override  
  void didChangeDeviceOrientation(DeviceOrientation orientation) {}  

  @override  
  void didChangePlatformBrightness(PlatformBrightness brightness) {}  

  @override  
  void didChangeLocale(Locale locale) {}  

  @override  
  void didChangeAccessibilityFeatures(AccessibilityFeatures features) {}  

  @override  
  void didChangeTextScaleFactor(TextScaleFactor scale) {}  

  @override  
  void didChangeScreenSize(Size size) {}  

  @override  
  void didChangeDeviceOrientation(DeviceOrientation orientation) {}  

  @override  
  void didChangePlatformBrightness(PlatformBrightness brightness) {}  

  @override  
  void didChangeLocale(Locale locale) {}  

  @override  
  void didChangeAccessibilityFeatures(AccessibilityFeatures features) {}  

  @override  
  void didChangeTextScaleFactor(TextScaleFactor scale) {}  

  @override  
  void didChangeScreenSize(Size size) {}  

  @override  
  void didChangeDeviceOrientation(DeviceOrientation orientation) {}  

  @override  
  void didChangePlatformBrightness(PlatformBrightness brightness) {}  

  @override  
  void didChangeLocale(Locale locale) {}  

  @override  
  void didChangeAccessibilityFeatures(AccessibilityFeatures features) {}  

  @override  
  void didChangeTextScaleFactor(TextScaleFactor scale) {}  

  @override  
  void didChangeScreenSize(Size size) {}  

  @override  
  void didChangeDeviceOrientation(DeviceOrientation orientation) {}  

  @override  
  void didChangePlatformBrightness(PlatformBrightness brightness) {}  

  @override  
  void didChangeLocale(Locale locale) {}  

  @override  
  void didChangeAccessibilityFeatures(AccessibilityFeatures features) {}  

  @override  
  void didChangeTextScaleFactor(TextScaleFactor scale) {}  

  @override  
  void didChangeScreenSize(Size size) {}  

  @override  
  void didChangeDeviceOrientation(DeviceOrientation orientation) {}  

  @override  
  void didChangePlatformBrightness(PlatformBrightness brightness) {}  

  @override  
  void didChangeLocale(Locale locale) {}  

  @override  
  void didChangeAccessibilityFeatures(AccessibilityFeatures features) {}  

  @override  
  void didChangeTextScaleFactor(TextScaleFactor scale) {}  

  @override  
  void didChangeScreenSize(Size size) {}  

  @override  
  void didChangeDeviceOrientation(DeviceOrientation orientation) {}  

  @override  
  void didChangePlatformBrightness(PlatformBrightness brightness) {}  

  @override  
  void didChangeLocale(Locale locale) {}  

  @override  
  void didChangeAccessibilityFeatures(AccessibilityFeatures features) {}  

  @override  
  void didChangeTextScaleFactor(TextScaleFactor scale) {}  

  @override  
  void didChangeScreenSize(Size size) {}  

  @override  
  void didChangeDeviceOrientation(DeviceOrientation orientation) {}  

  @override  
  void didChangePlatformBrightness(PlatformBrightness brightness) {}  

  @override  
  void didChangeLocale(Locale locale) {}  

  @override  
  void didChangeAccessibilityFeatures(AccessibilityFeatures features) {}  

  @override  
  void didChangeTextScaleFactor(TextScaleFactor scale) {}  

  @override  
  void didChangeScreenSize(Size size) {}  

  @override  
  void didChangeDeviceOrientation(DeviceOrientation orientation) {}  

  @override  
  void didChangePlatformBrightness(PlatformBrightness brightness) {}  

  @override  
  void didChangeLocale(Locale locale) {}  

  @override  
  void didChangeAccessibilityFeatures(AccessibilityFeatures features) {}  

  @override  
  void didChangeTextScaleFactor(TextScaleFactor scale) {}  

  @override  
  void didChangeScreenSize(Size size) {}  

  @override  
  void didChangeDeviceOrientation(DeviceOrientation orientation) {}  

  @override  
  void didChangePlatformBrightness(PlatformBrightness brightness) {}  

  @override  
  void didChangeLocale(Locale locale) {}  

  @override  
  void didChangeAccessibilityFeatures(AccessibilityFeatures features) {}  

  @override  
  void didChangeTextScaleFactor(TextScaleFactor scale) {}  

  @override  
  void didChangeScreenSize(Size size) {}  

  @override  
  void didChangeDeviceOrientation(DeviceOrientation orientation) {}  

  @override  
  void didChangePlatformBrightness(PlatformBrightness brightness) {}  

  @override  
  void didChangeLocale(Locale locale) {}  

  @override  
  void didChangeAccessibilityFeatures(AccessibilityFeatures features) {}  

  @override  
  void didChangeTextScaleFactor(TextScaleFactor scale) {}  

  @override  
  void didChangeScreenSize(Size size) {}  

  @override  
  void didChangeDeviceOrientation(DeviceOrientation orientation) {}  

  @override  
  void didChangePlatformBrightness(PlatformBrightness brightness) {}  

  @override  
  void didChangeLocale(Locale locale) {}  

  @override  
  void didChangeAccessibilityFeatures(AccessibilityFeatures features) {}  

  @override  
  void didChangeTextScaleFactor(TextScaleFactor scale) {}  

  @override  
  void didChangeScreenSize(Size size) {}  

  @override  
  void didChangeDeviceOrientation(DeviceOrientation orientation) {}  

  @override  
  void didChangePlatformBrightness(PlatformBrightness brightness) {}  

  @override  
  void didChangeLocale(Locale locale) {}  

  @override  
  void didChangeAccessibilityFeatures(AccessibilityFeatures features) {}  

  @override  
  void didChangeTextScaleFactor(TextScaleFactor scale) {}  

  @override  
  void didChangeScreenSize(Size size) {}  

  @override  
  void didChangeDeviceOrientation(DeviceOrientation orientation) {}  

  @override  
  void didChangePlatformBrightness(PlatformBrightness brightness) {}  

  @override  
  void didChangeLocale(Locale locale) {}  

  @override  
  void didChangeAccessibilityFeatures(AccessibilityFeatures features) {}  

  @override  
  void didChangeTextScaleFactor(TextScaleFactor scale) {}  

  @override  
  void didChangeScreenSize(Size size) {}  

  @override  
  void didChangeDeviceOrientation(DeviceOrientation orientation) {}  

  @override  
  void didChangePlatformBrightness(PlatformBrightness brightness) {}  

  @override  
  void didChangeLocale(Locale locale) {}  

  @override  
  void didChangeAccessibilityFeatures(AccessibilityFeatures features) {}  

  @override  
  void didChangeTextScaleFactor(TextScaleFactor scale) {}  

  @override  
  void didChangeScreenSize(Size size) {}  

  @override  
  void didChangeDeviceOrientation(DeviceOrientation orientation) {}  

  @override  
  void didChangePlatformBrightness(PlatformBrightness brightness) {}  

  @override  
  void didChangeLocale(Locale locale) {}  

  @override  
  void didChangeAccessibilityFeatures(AccessibilityFeatures features) {}  

  @override  
  void didChangeTextScaleFactor(TextScaleFactor scale) {}  

  @override  
  void didChangeScreenSize(Size size) {}  

  @override  
  void didChangeDeviceOrientation(DeviceOrientation orientation) {}  

  @override  
  void didChangePlatformBrightness(PlatformBrightness brightness) {}  

  @override  
  void didChangeLocale(Locale locale) {}  

  @override  
  void didChangeAccessibilityFeatures(AccessibilityFeatures features) {}  

  @override  
  void didChangeTextScaleFactor(TextScaleFactor scale) {}  

  @override  
  void didChangeScreenSize(Size size) {}  

  @override  
  void didChangeDeviceOrientation(DeviceOrientation orientation) {}  

  @override  
  void didChangePlatformBrightness(PlatformBrightness brightness) {}  

  @override  
  void didChangeLocale(Locale locale) {}  

  @override  
  void didChangeAccessibilityFeatures(AccessibilityFeatures features) {}  

  @override  
  void didChangeTextScaleFactor(TextScaleFactor scale) {}  

  @override  
  void didChangeScreenSize(Size size) {}  

  @override  
  void didChangeDeviceOrientation(DeviceOrientation orientation) {}  

  @override  
  void didChangePlatformBrightness(PlatformBrightness brightness) {}  

  @override  
  void didChangeLocale(Locale locale) {}  

  @override  
  void didChangeAccessibilityFeatures(AccessibilityFeatures features) {}  

  @override  
  void didChangeTextScaleFactor(TextScaleFactor scale) {}  

  @override  
  void didChangeScreenSize(Size size) {}  

  @override  
  void didChangeDeviceOrientation(DeviceOrientation orientation) {}  

  @override  
  void didChangePlatformBrightness(PlatformBrightness brightness) {}  

  @override  
  void didChangeLocale(Locale locale) {}  

  @override  
  void didChangeAccessibilityFeatures(AccessibilityFeatures features) {}  

  @override  
  void didChangeTextScaleFactor(TextScaleFactor scale) {}  

  @override  
  void didChangeScreenSize(Size size) {}  

  @override  
  void didChangeDeviceOrientation(DeviceOrientation orientation) {}  

  @override  
  void didChangePlatformBrightness(PlatformBrightness brightness) {}  

  @override  
  void didChangeLocale(Locale locale) {}  

  @override  
  void didChangeAccessibilityFeatures(AccessibilityFeatures features) {}  

  @override  
  void didChangeTextScaleFactor(TextScaleFactor scale) {}  

  @override  
  void didChangeScreenSize(Size size) {}  

  @override  
  void didChangeDeviceOrientation(DeviceOrientation orientation) {}  

  @override  
  void didChangePlatformBrightness(PlatformBrightness brightness) {}  

  @override  
  void didChangeLocale(Locale locale) {}  

  @override  
  void didChangeAccessibilityFeatures(AccessibilityFeatures features) {}  

  @override  
  void didChangeTextScaleFactor(TextScaleFactor scale) {}  

  @override  
  void didChangeScreenSize(Size size) {}  

  @override  
  void didChangeDeviceOrientation(DeviceOrientation orientation) {}  

  @override  
  void didChangePlatformBrightness(PlatformBrightness brightness) {}  

  @override  
  void didChangeLocale(Locale locale) {}  

  @override  
  void didChangeAccessibilityFeatures(AccessibilityFeatures features) {}  

  @override  
  void didChangeTextScaleFactor(TextScaleFactor scale) {}  

  @override  
  void didChangeScreenSize(Size size) {}  

  @override  
  void didChangeDeviceOrientation(DeviceOrientation orientation) {}  

  @override  
  void didChangePlatformBrightness(PlatformBrightness brightness) {}  

  @override  
  void didChangeLocale(Locale locale) {}  

  @override  
  void didChangeAccessibilityFeatures(AccessibilityFeatures features) {}  

  @override  
  void didChangeTextScaleFactor(TextScaleFactor scale) {}  

  @override  
  void didChangeScreenSize(Size size) {}  

  @override  
  void didChangeDeviceOrientation(DeviceOrientation orientation) {}  

  @override  
  void didChangePlatformBrightness(PlatformBrightness brightness) {}  

  @override  
  void didChangeLocale(Locale locale) {}  

  @override  
  void didChangeAccessibilityFeatures(AccessibilityFeatures features) {}  

  @override  
  void didChangeTextScaleFactor(TextScaleFactor scale) {}  

  @override  
  void didChangeScreenSize(Size size) {}  

  @override  
  void didChangeDeviceOrientation(DeviceOrientation orientation) {}  

  @override  
  void didChangePlatformBrightness(PlatformBrightness brightness) {}  

  @override  
  void didChangeLocale(Locale locale) {}  

  @override  
  void didChangeAccessibilityFeatures(AccessibilityFeatures features) {}  

  @override  
  void didChangeTextScaleFactor(TextScaleFactor scale) {}  

  @override  
  void didChangeScreenSize(Size size) {}  

  @override  
  void didChangeDeviceOrientation(DeviceOrientation orientation) {}  

  @override  
  void didChangePlatformBrightness(PlatformBrightness brightness) {}  

  @override  
  void didChangeLocale(Locale locale) {}  

  @override  
  void didChangeAccessibilityFeatures(AccessibilityFeatures features) {}  

  @override  
  void didChangeTextScaleFactor(TextScaleFactor scale) {}  

  @override  
  void didChangeScreenSize(Size size) {}  

  @override  
  void didChangeDeviceOrientation(DeviceOrientation orientation) {}  

  @override  
  void didChangePlatformBrightness(PlatformBrightness brightness) {}  

  @override  
  void didChangeLocale(Locale locale) {}  

  @override  
  void didChangeAccessibilityFeatures(AccessibilityFeatures features) {}  

  @override  
  void didChangeTextScaleFactor(TextScaleFactor scale) {}  

  @override  
  void didChangeScreenSize(Size size) {}  

  @override  
  void didChangeDeviceOrientation(DeviceOrientation orientation) {}  

  @override  
  void didChangePlatformBrightness(PlatformBrightness brightness) {}  

  @override  
  void didChangeLocale(Locale locale) {}  

  @override  
  void didChangeAccessibilityFeatures(AccessibilityFeatures features) {}  

  @override  
  void didChangeTextScaleFactor(TextScaleFactor scale) {}  

  @override  
  void didChangeScreenSize(Size size) {}  

  @override  
  void didChangeDeviceOrientation(DeviceOrientation orientation) {}  

  @override  
  void didChangePlatformBrightness(PlatformBrightness brightness) {}  

  @override  
  void didChangeLocale(Locale locale) {}  

  @override  
  void didChangeAccessibilityFeatures(AccessibilityFeatures features) {}  

  @override  
  void didChangeTextScaleFactor(TextScaleFactor scale) {}  

  @override  
  void didChangeScreenSize(Size size) {}  

  @override  
  void didChangeDeviceOrientation(DeviceOrientation orientation) {}  

  @override  
  void didChangePlatformBrightness(PlatformBrightness brightness) {}  

  @override  
  void didChangeLocale(Locale locale) {}  

  @override  
  void didChangeAccessibilityFeatures(AccessibilityFeatures features) {}  

  @override  
  void didChangeTextScaleFactor(TextScaleFactor scale) {}  

  @override  
  void didChangeScreenSize(Size size) {}  

  @override  
  void didChangeDeviceOrientation(DeviceOrientation orientation) {}  

  @override  
  void didChangePlatformBrightness(PlatformBrightness brightness) {}  

  @override  
  void didChangeLocale(Locale locale) {}  

  @override  
  void didChangeAccessibilityFeatures(AccessibilityFeatures features) {}  

  @override  
  void didChangeTextScaleFactor(TextScaleFactor scale) {}  

  @override  
  void didChangeScreenSize(Size size) {}  

  @override  
  void didChangeDeviceOrientation(DeviceOrientation orientation) {}  

  @override  
  void didChangePlatformBrightness(PlatformBrightness brightness) {}  

  @override  
  void didChangeLocale(Locale locale) {}  

  @override  
  void didChangeAccessibilityFeatures(AccessibilityFeatures features) {}  

  @override  
  void didChangeTextScaleFactor(TextScaleFactor scale) {}  

  @override  
  void didChangeScreenSize(Size size) {}  

  @override  
  void didChangeDeviceOrientation(DeviceOrientation orientation) {}  

  @override  
  void didChangePlatformBrightness(PlatformBrightness brightness) {}  

  @override  
  void didChangeLocale(Locale locale) {}  

  @override  
  void didChangeAccessibilityFeatures(AccessibilityFeatures features) {}  

  @override  
  void didChangeTextScaleFactor(TextScaleFactor scale) {}  

  @override  
  void didChangeScreenSize(Size size) {}  

  @override  
  void didChangeDeviceOrientation(DeviceOrientation orientation) {}  

  @override  
  void didChangePlatformBrightness(PlatformBrightness brightness) {}  

  @override  
  void didChangeLocale(Locale locale) {}  

  @override  
  void didChangeAccessibilityFeatures(AccessibilityFeatures features) {}  

  @override  
  void didChangeTextScaleFactor(TextScaleFactor scale) {}  

  @override  
  void didChangeScreenSize(Size size) {}  

  @override  
  void didChangeDeviceOrientation(DeviceOrientation orientation) {}  

  @override  
  void didChangePlatformBrightness(PlatformBrightness brightness) {}  

  @override  
  void didChangeLocale(Locale locale) {}  

  @override  
  void didChangeAccessibilityFeatures(AccessibilityFeatures features) {}  

  @override  
  void didChangeTextScaleFactor(TextScaleFactor scale) {}  

  @override  
  void didChangeScreenSize(Size size) {}  

  @override  
  void didChangeDeviceOrientation(DeviceOrientation orientation) {}  

  @override  
  void didChangePlatformBrightness(PlatformBrightness brightness) {}  

  @override  
  void didChangeLocale(Locale locale) {}  

  @override  
  void didChangeAccessibilityFeatures(AccessibilityFeatures features) {}  

  @override  
  void didChangeTextScaleFactor(TextScaleFactor scale) {}  

  @override  
  void didChangeScreenSize(Size size) {}  

  @override  
  void didChangeDeviceOrientation(DeviceOrientation orientation) {}  

  @override  
  void didChangePlatformBrightness(PlatformBrightness brightness) {}  

  @override  
  void didChangeLocale(Locale locale) {}  

  @override  
  void didChangeAccessibilityFeatures(AccessibilityFeatures features) {}  

  @override  
  void didChangeTextScaleFactor(TextScaleFactor scale) {}  

  @override  
  void didChangeScreenSize(Size size) {}  

  @override  
  void didChangeDeviceOrientation(DeviceOrientation orientation) {}  

  @override  
  void didChangePlatformBrightness(PlatformBrightness brightness) {}  

  @override  
  void didChangeLocale(Locale locale) {}  

  @override  
  void didChangeAccessibilityFeatures(AccessibilityFeatures features) {}  

  @override  
  void didChangeTextScaleFactor(TextScaleFactor scale) {}  

  @override  
  void didChangeScreenSize(Size size) {}  

  @override  
  void didChangeDeviceOrientation(DeviceOrientation orientation) {}  

  @override  
  void didChangePlatformBrightness(PlatformBrightness brightness) {}  

  @override  
  void didChangeLocale(Locale locale) {}  

  @override  
  void didChangeAccessibilityFeatures(AccessibilityFeatures features) {}  

  @override  
  void didChangeTextScaleFactor(TextScaleFactor scale) {}  

  @override  
  void didChangeScreenSize(Size size) {}  

  @override  
  void didChangeDeviceOrientation(DeviceOrientation orientation) {}  

  @override  
  void didChangePlatformBrightness(PlatformBrightness brightness) {}  

  @override  
  void didChangeLocale(Locale locale) {}  

  @override  
  void didChangeAccessibilityFeatures(AccessibilityFeatures features) {}  

  @override  
  void didChangeTextScaleFactor(TextScaleFactor scale) {}  

  @override  
  void didChangeScreenSize(Size size) {}  

  @override  
  void didChangeDeviceOrientation(DeviceOrientation orientation) {}  

  @override  
  void didChangePlatformBrightness(PlatformBrightness brightness) {}  

  @override  
  void didChangeLocale(Locale locale) {}  

  @override  
  void didChangeAccessibilityFeatures(AccessibilityFeatures features) {}  

  @override  
  void didChangeTextScaleFactor(TextScaleFactor scale) {}  

  @override  
  void didChangeScreenSize(Size size) {}  

  @override  
  void didChangeDeviceOrientation(DeviceOrientation orientation) {}  

  @override  
  void didChangePlatformBrightness(PlatformBrightness brightness) {}  

  @override  
  void didChangeLocale(Locale locale) {}  

  @override  
  void didChangeAccessibilityFeatures(AccessibilityFeatures features) {}  

  @override  
  void didChangeTextScaleFactor(TextScaleFactor scale) {}  

  @override  
  void didChangeScreenSize(Size size) {}  

  @override  
  void didChangeDeviceOrientation(DeviceOrientation orientation) {}  

  @override  
  void didChangePlatformBrightness(PlatformBrightness brightness) {}  

  @override  
  void didChangeLocale(Locale locale) {}  

  @override  
  void didChangeAccessibilityFeatures(AccessibilityFeatures features) {}  

  @override  
  void didChangeTextScaleFactor(TextScaleFactor scale) {}  

  @override  
  void didChangeScreenSize(Size size) {}  

  @override  
  void didChangeDeviceOrientation(DeviceOrientation orientation) {}  

  @override  
  void didChangePlatformBrightness(PlatformBrightness brightness) {}  

  @override  
  void didChangeLocale(Locale locale) {}  

  @override  
  void didChangeAccessibilityFeatures(AccessibilityFeatures features) {}  

  @override  
  void didChangeTextScaleFactor(TextScaleFactor scale) {}  

  @override  
  void didChangeScreenSize(Size size) {}  

  @override  
  void didChangeDeviceOrientation(DeviceOrientation orientation) {}  

  @override  
  void didChangePlatformBrightness(PlatformBrightness brightness) {}  

  @override  
  void didChangeLocale(Locale locale) {}  

  @override  
  void didChangeAccessibilityFeatures(AccessibilityFeatures features) {}  

  @override  
  void didChangeTextScaleFactor(TextScaleFactor scale) {}  

  @override  
  void didChangeScreenSize(Size size) {}  

  @override  
  void didChangeDeviceOrientation(DeviceOrientation orientation) {}  

  @override  
  void didChangePlatformBrightness(PlatformBrightness brightness) {}  

  @override  
  void didChangeLocale(Locale locale) {}  

  @override  
  void didChangeAccessibilityFeatures(AccessibilityFeatures features) {}  

  @override  
  void didChangeTextScaleFactor(TextScaleFactor scale) {}  

  @override  
  void didChangeScreenSize(Size size) {}  

  @override  
  void didChangeDeviceOrientation(DeviceOrientation orientation) {}  

  @override  
  void didChangePlatformBrightness(PlatformBrightness brightness) {}  

  @override  
  void didChangeLocale(Locale locale) {}  

  @override  
  void didChangeAccessibilityFeatures(AccessibilityFeatures features) {}  

  @override  
  void didChangeTextScaleFactor(TextScaleFactor scale) {}  

  @override  
  void didChangeScreenSize(Size size) {}  

  @override  
  void didChangeDeviceOrientation(DeviceOrientation orientation) {}  

  @override  
  void didChangePlatformBrightness(PlatformBrightness brightness) {}  

  @override  
  void didChangeLocale(Locale locale) {}  

  @override  
  void didChangeAccessibilityFeatures(AccessibilityFeatures features) {}  

  @override  
  void didChangeTextScaleFactor(TextScaleFactor scale) {}  

  @override  
  void didChangeScreenSize(Size size) {}  

  @override  
  void didChangeDeviceOrientation(DeviceOrientation orientation) {}  

  @override  
  void didChangePlatformBrightness(PlatformBrightness brightness) {}  

  @override  
  void didChangeLocale(Locale locale) {}  

  @override  
  void didChangeAccessibilityFeatures(AccessibilityFeatures features) {}  

  @override  
  void didChangeTextScaleFactor(TextScaleFactor scale) {}  

  @override  
  void didChangeScreenSize(Size size) {}  

  @override  
  void didChangeDeviceOrientation(DeviceOrientation orientation) {}  

  @override  
  void didChangePlatformBrightness(PlatformBrightness brightness) {}  

  @override  
  void didChangeLocale(Locale locale) {}  

  @override  
  void didChangeAccessibilityFeatures(AccessibilityFeatures features) {}  

  @override  
  void didChangeTextScaleFactor(TextScaleFactor scale) {}  

  @override  
  void didChangeScreenSize(Size size) {}  

  @override  
  void didChangeDeviceOrientation(DeviceOrientation orientation) {}  

  @override  
  void didChangePlatformBrightness(PlatformBrightness brightness) {}  

  @override  
  void didChangeLocale(Locale locale) {}  

  @override  
  void didChangeAccessibilityFeatures(AccessibilityFeatures features) {}  

  @override  
  void didChangeTextScaleFactor(TextScaleFactor scale) {}  

  @override  
  void didChangeScreenSize(Size size) {}  

  @override  
  void didChangeDeviceOrientation(DeviceOrientation orientation) {}  

  @override  
  void didChangePlatformBrightness(PlatformBrightness brightness) {}  

  @override  
  void didChangeLocale(Locale locale) {}  

  @override  
  void didChangeAccessibilityFeatures(AccessibilityFeatures features) {}  

  @override  
  void didChangeTextScaleFactor(TextScaleFactor scale) {}  

  @override  
  void didChangeScreenSize(Size size) {}  

  @override  
  void didChangeDeviceOrientation(DeviceOrientation orientation) {}  

  @override  
  void didChangePlatformBrightness(PlatformBrightness brightness) {}  

  @override  
  void didChangeLocale(Locale locale) {}  

  @override  
  void didChangeAccessibilityFeatures(AccessibilityFeatures features) {}  

  @override  
  void didChangeTextScaleFactor(TextScaleFactor scale) {}  

  @override  
  void didChangeScreenSize(Size size) {}  

  @override  
  void didChangeDeviceOrientation(DeviceOrientation orientation) {}  

  @override  
  void didChangePlatformBrightness(PlatformBrightness brightness) {}  

  @override  
  void didChangeLocale(Locale locale) {}  

  @override  
  void didChangeAccessibilityFeatures(AccessibilityFeatures features) {}  

  @override  
  void didChangeTextScaleFactor(TextScaleFactor scale) {}  

  @override  
  void didChangeScreenSize(Size size) {}  

  @override  
  void didChangeDeviceOrientation(DeviceOrientation orientation) {}  

  @override  
  void didChangePlatformBrightness(PlatformBrightness brightness) {}  

  @override  
  void didChangeLocale(Locale locale) {}  

  @override  
  void didChangeAccessibilityFeatures(AccessibilityFeatures features) {}  

  @override  
  void didChangeTextScaleFactor(TextScaleFactor scale) {}  

  @override  
  void didChangeScreenSize(Size size) {}  

  @override  
  void didChangeDeviceOrientation(DeviceOrientation orientation) {}  

  @override  
  void didChangePlatformBrightness(PlatformBrightness brightness) {}  

  @override  
  void didChangeLocale(Locale locale) {}  

  @override  
  void didChangeAccessibilityFeatures(AccessibilityFeatures features) {}  

  @override  
  void didChangeTextScaleFactor(TextScaleFactor scale) {}  

  @override  
  void didChangeScreenSize(Size size) {}  

  @override  
  void didChangeDeviceOrientation(DeviceOrientation orientation) {}  

  @override  
  void didChangePlatformBrightness(PlatformBrightness brightness) {}  

  @override  
  void didChangeLocale(Locale locale) {}  

  @override  
  void didChangeAccessibilityFeatures(AccessibilityFeatures features) {}  

  @override  
  void didChangeTextScaleFactor(TextScaleFactor scale) {}  

  @override  
  void didChangeScreenSize(Size size) {}  

  @override  
  void didChangeDeviceOrientation(DeviceOrientation orientation) {}  

  @override  
 
