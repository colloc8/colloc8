/* 
 * Copyright (C) 2026 [The Organisation]  
 * This file is subject to the license agreement found in the  
 * root of this project in the file: license.md  
 */  

import 'package:flutter/material.dart';  
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';  
import 'package:flutter/widgets.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;  
import 'package:flutter/widgets.dart';
import 'package:core/registry/app.dart';  
import 'package:flutter/widgets.dart';
import 'package:core/core/apps/ai/global/ai_chat.dart';  
import 'package:flutter/widgets.dart';

void main() {  
  group('AiChatDialog', () {  
    test('renders correctly with messages and onSubmitted callback', () {  
      /// Verifies that the widget renders correctly when provided with messages and an onSubmit callback.  
      final messages = [  
        ChatMessage(text: 'Hello', isUser: true),  
        ChatMessage(text: 'Hi', isUser: false),  
      ];  
      final onSubmitted = (String text) {};  
      final widget = AiChatDialog(  
        messages: messages,  
        onSubmitted: onSubmitted,  
      );  
      expect(widget, isA<AiChatDialog>());  
    });  

    test('handles submitted text', () {  
      /// Verifies that the widget handles submitted text correctly.  
      final messages = [  
        ChatMessage(text: 'Hello', isUser: true),  
      ];  
      final onSubmitted = (String text) {};  
      final widget = AiChatDialog(  
        messages: messages,  
        onSubmitted: onSubmitted,  
      );  
      final tester = WidgetTester();  
      await tester.pumpWidget(MaterialApp(home: Scaffold(body: widget)));  
      await tester.enterText(find.byType(TextField), 'Test message');  
      await tester.press(find.text('Send'));  
      expect(onSubmitted.call('Test message'), isTrue);  
    });  

    test('copies entire chat to clipboard', () async {  
      /// Verifies that the widget copies the entire chat to the clipboard.  
      final messages = [  
        ChatMessage(text: 'Hello', isUser: true),  
        ChatMessage(text: 'Hi', isUser: false),  
      ];  
      final onSubmitted = (String text) {};  
      final widget = AiChatDialog(  
        messages: messages,  
        onSubmitted: onSubmitted,  
      );  
      final tester = WidgetTester();  
      await tester.pumpWidget(MaterialApp(home: Scaffold(body: widget)));  
      await tester.press(find.byTooltip('Copy entire chat'));  
      expect(await Clipboard.getData(ClipboardDataFormat.text), isNotNull);  
    });  

    test('listens to speech input', () async {  
      /// Verifies that the widget listens to speech input.  
      final messages = [  
        ChatMessage(text: 'Hello', isUser: true),  
      ];  
      final onSubmitted = (String text) {};  
      final widget = AiChatDialog(  
        messages: messages,  
        onSubmitted: onSubmitted,  
      );  
      final tester = WidgetTester();  
      await tester.pumpWidget(MaterialApp(home: Scaffold(body: widget)));  
      // Mock speech recognition to simulate listening  
      stt.SpeechToText().listen(onResult: (val) {  
        expect(val.recognizedWords, 'Test');  
      });  
    });  

    test('disposes resources', () {  
      /// Verifies that the widget disposes of its resources when disposed.  
      final messages = [  
        ChatMessage(text: 'Hello', isUser: true),  
      ];  
      final onSubmitted = (String text) {};  
      final widget = AiChatDialog(  
        messages: messages,  
        onSubmitted: onSubmitted,  
      );  
      final tester = WidgetTester();  
      await tester.pumpWidget(MaterialApp(home: Scaffold(body: widget)));  
      widget.dispose();  
      expect(widget._textController.hasListeners, isFalse);  
      expect(widget._scrollController.hasClients, isFalse);  
      expect(widget._inputFocusNode.hasListeners, isFalse);  
      expect(widget._animationController.isAnimating, isFalse);  
    });  
  });  
}
