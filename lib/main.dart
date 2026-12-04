/*
 * Copyright (C) 2026 [The Organisation]
 * This file is subject to the license agreement found in the
 * root of this project in the file: license.md
 */

import 'dart:async';
import 'package:material_ui/material_ui.dart';
// import 'package:window_manager/window_manager.dart';
// import 'package:webview_cef/webview_cef.dart' as webview;

// Your Registries
import 'package:core/registry/app.dart';
import 'package:core/registry/routes.dart';

import 'all.dart';
import 'init.dart';

Future<void> main() async {
  runZonedGuarded(
    () async {
      WidgetsFlutterBinding.ensureInitialized();

      FlutterError.onError = (FlutterErrorDetails details) {
        FlutterError.presentError(details);
        GlobalResources().logStackTraceError(details.exception, details.stack);
      };

      keybindings.defaultConfig();
      registerAllConfiguration();
      await Init.init();
      runApp(
        ActiveConfiguration.provide(
          child: MultiBlocProvider(
            providers: [
              BlocProvider<SwatBloc>(
                create: (context) => SwatRegistry.create(),
              ),
            ],
            child: const MyApp(),
          ),
        ),
      );
    },
    (error, stack) {
      debugPrint('FATAL: $error\n$stack');
      GlobalResources().logStackTraceError(error, stack);
    },
  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool _isAiChatPinnedOpen = false;
  bool _isAiDialogShown = false;
  bool _isAiLoading = false;
  // State for the global AI chat is hoisted to the top-level app state
  // to ensure it persists across layout changes (dialog vs. pinned).
  final List<ChatMessage> _messages = [];

  @override
  void initState() {
    super.initState();
    // windowManager.addListener(this);
    // Pre-populate with a welcome message.
    _addMessage("Hello! How can I assist you today?", isUser: false);
    // windowManager.setPreventClose(true);
  }

  @override
  void dispose() {
    // windowManager.removeListener(this);
    keybindings.dispose();
    super.dispose();
  }

  void _addMessage(String text, {required bool isUser}) {
    setState(() {
      _messages.insert(0, ChatMessage(text: text, isUser: isUser));
    });
  }

  Future<void> _handleSubmitted(String text) async {
    if (text.trim().isEmpty || _isAiLoading) return;
    _addMessage(text, isUser: true);

    // Check for AI commands
    final commandResponse = aiCommands.run(text.trim());
    if (commandResponse != null) {
      // If it's a command, we use the command's output as the prompt for the AI
      text = commandResponse;
    }

    setState(() {
      _isAiLoading = true;
    });

    try {
      final aiResponse = await aiRequests.getResponse(text);
      _addMessage(aiResponse, isUser: false);
    } catch (e) {
      _addMessage("Sorry, an error occurred: $e", isUser: false);
    } finally {
      if (mounted) {
        setState(() {
          _isAiLoading = false;
        });
      }
    }
  }

  // @override
  // Future<void> onWindowClose() async {
  //   try {
  //     await webview.WebviewManager().quit();
  //   } catch (e) {
  //     GlobalResources().logError('Failed to quit webview manager: $e', null);
  //   }
  //   await windowManager.destroy();
  // }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeData>(
      valueListenable: themeNotifier,
      builder: (context, theme, _) {
        return MaterialApp(
          navigatorKey: aiKey,
          title: context.labels['title_window'] ?? "App",
          debugShowCheckedModeBanner: false,
          theme: theme.copyWith(
            pageTransitionsTheme: const PageTransitionsTheme(
              builders: {
                TargetPlatform.android: NoTransitionsBuilder(),
                TargetPlatform.iOS: NoTransitionsBuilder(),
                TargetPlatform.macOS: NoTransitionsBuilder(),
                TargetPlatform.windows: NoTransitionsBuilder(),
                TargetPlatform.linux: NoTransitionsBuilder(),
                TargetPlatform.fuchsia: NoTransitionsBuilder(),
              },
            ),
          ),
          initialRoute: '/',
          routes: {...appRoutes},
          builder: (context, child) {
            final width = MediaQuery.of(context).size.width;
            final isLargeScreen = width > 800;

            final mainContent = Material(
              child: child ?? const SizedBox.shrink(),
            );

            final bool showSidebar = isLargeScreen && _isAiChatPinnedOpen;
            final bool showFab =
                !showSidebar && !_isAiDialogShown && context.isAllowed('ai');

            return Stack(
              children: [
                // Main Content with dynamic margin
                AnimatedPositioned(
                  duration: const Duration(milliseconds: 200),
                  left: 0,
                  right: showSidebar ? 400 : 0,
                  top: 0,
                  bottom: 0,
                  child: mainContent,
                ),

                // Sidebar (Pinned Chat)
                if (showSidebar)
                  Positioned(
                    right: 0,
                    top: 0,
                    bottom: 0,
                    width: 400,
                    child: Container(
                      decoration: BoxDecoration(
                        border: Border(
                          left: BorderSide(
                            color: Colors.grey.shade300,
                            width: 1.0,
                          ),
                        ),
                      ),
                      child: HeroControllerScope(
                        controller: MaterialApp.createMaterialHeroController(),
                        // A nested Navigator is crucial here. It provides the Overlay needed
                        // by the TextField within the chat. Without this, the TextField
                        // would crash.
                        child: Navigator(
                          onDidRemovePage: (page) {
                            // We manage closing via state
                          },
                          pages: [
                            MaterialPage(
                              child: Material(
                                elevation: 4,
                                child: AiChatDialog(
                                  isPinned: true,
                                  isLoading: _isAiLoading,
                                  messages: _messages,
                                  onSubmitted: _handleSubmitted,
                                  onClose: () {
                                    setState(() {
                                      _isAiChatPinnedOpen = false;
                                    });
                                  },
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                // FAB (Floating Chat Button)
                if (showFab)
                  Positioned(
                    right: 16.0,
                    bottom: 16.0,
                    child: FloatingActionButton(
                      onPressed: () {
                        if (isLargeScreen) {
                          setState(() {
                            _isAiChatPinnedOpen = true;
                          });
                        } else {
                          // On smaller screens, just update state to show the dialog
                          setState(() {
                            _isAiDialogShown = true;
                          });
                        }
                      },
                      child: const Icon(Icons.chat),
                    ),
                  ),

                // Dialog (Overlay Chat for smaller screens)
                if (_isAiDialogShown)
                  Positioned.fill(
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          _isAiDialogShown = false;
                        });
                      },
                      child: Container(
                        color: Colors.black.withValues(alpha: 0.5),
                        alignment: Alignment.center,
                        child: GestureDetector(
                          onTap: () {},
                          child: HeroControllerScope(
                            controller:
                                MaterialApp.createMaterialHeroController(),
                            child: Navigator(
                              onDidRemovePage: (page) {
                                // We manage closing via state
                              },
                              pages: [
                                MaterialPage(
                                  child: AiChatDialog(
                                    isPinned: false,
                                    isLoading: _isAiLoading,
                                    messages: _messages,
                                    onSubmitted: _handleSubmitted,
                                    onClose: () {
                                      setState(() {
                                        _isAiDialogShown = false;
                                      });
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            );
          },
        );
      },
    );
  }
}

class NoTransitionsBuilder extends PageTransitionsBuilder {
  const NoTransitionsBuilder();

  @override
  Widget buildTransitions<T>(
    PageRoute route,
    BuildContext context,
    Animation animation,
    Animation secondaryAnimation,
    Widget child,
  ) {
    return child;
  }
}
