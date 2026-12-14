import 'package:flutter/material.dart';
import 'package:myapp/models/nav_item.dart';
import 'package:myapp/pages/about_page.dart';
import 'package:myapp/pages/faq_page.dart';
import 'package:myapp/pages/home_page.dart';
import 'package:myapp/pages/profile_page.dart';
import 'package:myapp/pages/settings_page.dart';
import 'package:myapp/widgets/burger_menu_drawer.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Activity sa Menu',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6750A4),
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFF7F4FB),
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          elevation: 0,
          scrolledUnderElevation: 2,
        ),
      ),
      home: const MainPage(),
    );
  }
}

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  NavSection selectedSection = NavSection.home;
  bool isChatOpen = false;
  List<String> messages = [];
  TextEditingController chatController = TextEditingController();

  @override
  void dispose() {
    chatController.dispose();
    super.dispose();
  }

  void selectSection(NavSection section) {
    setState(() {
      selectedSection = section;
    });
  }

  void openChat() {
    setState(() {
      isChatOpen = true;
    });

    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (dialogContext, setDialogState) {
            return AlertDialog(
              insetPadding: const EdgeInsets.all(16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              titlePadding: EdgeInsets.zero,
              title: Container(
                height: 58,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF6750A4), Color(0xFF8068C5)],
                  ),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  ),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    const Icon(Icons.chat_rounded, color: Colors.white),
                    const SizedBox(width: 10),
                    const Expanded(
                      child: Text(
                        'Chat',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: () {
                        Navigator.of(dialogContext).pop();
                      },
                      icon: const Icon(
                        Icons.close_rounded,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
              content: SizedBox(
                width: 340,
                height: 380,
                child: Column(
                  children: [
                    Expanded(
                      child: messages.isEmpty
                          ? const Center(child: Text('No messages yet'))
                          : ListView.builder(
                              itemCount: messages.length,
                              itemBuilder: (context, index) {
                                return Align(
                                  alignment: Alignment.centerRight,
                                  child: Container(
                                    margin: const EdgeInsets.symmetric(
                                      vertical: 4,
                                    ),
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 14,
                                      vertical: 10,
                                    ),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFF6750A4),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Text(
                                      messages[index],
                                      style: const TextStyle(
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                    ),
                    const Divider(height: 1),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: chatController,
                            onSubmitted: (_) {
                              sendMessage();
                              setDialogState(() {});
                            },
                            decoration: const InputDecoration(
                              hintText: 'Type a message...',
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        IconButton.filled(
                          onPressed: () {
                            sendMessage();
                            setDialogState(() {});
                          },
                          icon: const Icon(Icons.send),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              contentPadding: const EdgeInsets.fromLTRB(12, 12, 12, 12),
            );
          },
        );
      },
    ).then((_) {
      if (mounted) {
        setState(() {
          isChatOpen = false;
        });
      }
    });
  }

  void closeChat() {
    setState(() {
      isChatOpen = false;
    });
  }

  void sendMessage() {
    String text = chatController.text.trim();

    if (text.isEmpty) {
      return;
    }

    setState(() {
      messages.add(text);
    });

    chatController.clear();
  }

  Widget getPage() {
    if (selectedSection == NavSection.home) {
      return const HomePage();
    } else if (selectedSection == NavSection.profile) {
      return const ProfilePage();
    } else if (selectedSection == NavSection.about) {
      return const AboutPage();
    } else if (selectedSection == NavSection.settings) {
      return const SettingsPage();
    } else {
      return const FaqPage();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                Icons.menu_book_rounded,
                size: 20,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
            const SizedBox(width: 10),
            Text(selectedSection.label),
          ],
        ),
      ),
      drawer: BurgerMenuDrawer(
        selectedSection: selectedSection,
        onSelectSection: selectSection,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          double chatWidth = 340;
          double chatHeight = 400;

          if (constraints.maxWidth < 372) {
            chatWidth = constraints.maxWidth - 32;
            if (chatWidth < 220) chatWidth = 220;
          }

          if (constraints.maxHeight < 488) {
            chatHeight = constraints.maxHeight - 104;
            if (chatHeight < 160) chatHeight = 160;
          }

          return Stack(
            children: [
              getPage(),
              if (isChatOpen)
                Positioned(
                  right: 16,
                  bottom: 88,
                  child: Material(
                    elevation: 8,
                    borderRadius: BorderRadius.circular(16),
                    clipBehavior: Clip.antiAlias,
                    child: SizedBox(
                      width: chatWidth,
                      height: chatHeight,
                      child: Column(
                        children: [
                          Container(
                            height: 58,
                            decoration: const BoxDecoration(
                              gradient: LinearGradient(
                                colors: [Color(0xFF6750A4), Color(0xFF8068C5)],
                              ),
                            ),
                            padding: const EdgeInsets.symmetric(horizontal: 14),
                            child: Row(
                              children: [
                                Container(
                                  width: 36,
                                  height: 36,
                                  decoration: const BoxDecoration(
                                    color: Color(0x32FFFFFF),
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(
                                    Icons.chat_rounded,
                                    color: Colors.white,
                                    size: 20,
                                  ),
                                ),
                                const SizedBox(width: 10),
                                const Expanded(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Chat',
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 15,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      Text(
                                        'Messages',
                                        style: TextStyle(
                                          color: Colors.white70,
                                          fontSize: 11,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                IconButton(
                                  onPressed: closeChat,
                                  style: IconButton.styleFrom(
                                    backgroundColor: Colors.white.withValues(
                                      alpha: 0.14,
                                    ),
                                  ),
                                  icon: const Icon(
                                    Icons.close_rounded,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Expanded(
                            child: Container(
                              color: const Color(0xFFFBF9FE),
                              child: messages.isEmpty
                                  ? const Center(
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Icon(
                                            Icons.chat_bubble_outline_rounded,
                                            size: 42,
                                            color: Color(0xFF9A8CC6),
                                          ),
                                          SizedBox(height: 8),
                                          Text(
                                            'No messages yet',
                                            style: TextStyle(
                                              color: Color(0xFF746E7E),
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ],
                                      ),
                                    )
                                  : ListView.builder(
                                      padding: const EdgeInsets.all(12),
                                      itemCount: messages.length,
                                      itemBuilder: (context, index) {
                                        return Align(
                                          alignment: Alignment.centerRight,
                                          child: Container(
                                            margin: const EdgeInsets.symmetric(
                                              vertical: 4,
                                            ),
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 14,
                                              vertical: 10,
                                            ),
                                            constraints: const BoxConstraints(
                                              maxWidth: 250,
                                            ),
                                            decoration: BoxDecoration(
                                              color: const Color(0xFF6750A4),
                                              borderRadius:
                                                  const BorderRadius.only(
                                                    topLeft: Radius.circular(
                                                      16,
                                                    ),
                                                    topRight: Radius.circular(
                                                      16,
                                                    ),
                                                    bottomLeft: Radius.circular(
                                                      16,
                                                    ),
                                                    bottomRight:
                                                        Radius.circular(4),
                                                  ),
                                              boxShadow: [
                                                BoxShadow(
                                                  color: const Color(0xFF6750A4)
                                                      .withValues(alpha: 0.16),
                                                  blurRadius: 6,
                                                  offset: const Offset(0, 3),
                                                ),
                                              ],
                                            ),
                                            child: Text(
                                              messages[index],
                                              style: const TextStyle(
                                                color: Colors.white,
                                              ),
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                            ),
                          ),
                          const Divider(height: 1),
                          Container(
                            color: Colors.white,
                            padding: const EdgeInsets.fromLTRB(10, 8, 10, 10),
                            child: Row(
                              children: [
                                Expanded(
                                  child: TextField(
                                    controller: chatController,
                                    onSubmitted: (_) => sendMessage(),
                                    decoration: InputDecoration(
                                      hintText: 'Type a message...',
                                      filled: true,
                                      fillColor: const Color(0xFFF3EFF8),
                                      isDense: true,
                                      contentPadding:
                                          const EdgeInsets.symmetric(
                                            horizontal: 14,
                                            vertical: 12,
                                          ),
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(22),
                                        borderSide: BorderSide.none,
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                IconButton.filled(
                                  onPressed: sendMessage,
                                  tooltip: 'Send message',
                                  icon: const Icon(Icons.send_rounded),
                                  style: IconButton.styleFrom(
                                    backgroundColor: const Color(0xFF6750A4),
                                    foregroundColor: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
            ],
          );
        },
      ),
      floatingActionButton: SizedBox(
        width: 58,
        height: 58,
        child: FloatingActionButton(
          onPressed: isChatOpen ? closeChat : openChat,
          tooltip: isChatOpen ? 'Close chat' : 'Open chat',
          elevation: 6,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          child: Icon(
            isChatOpen ? Icons.close_rounded : Icons.chat_rounded,
            size: 26,
          ),
        ),
      ),
    );
  }
}
