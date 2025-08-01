import 'package:flutter/material.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        backgroundColor: Colors.grey[50],
        appBar: AppBar(
          title: const Text(
            "Comm App",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 24,
            ),
          ),
          centerTitle: true,
          backgroundColor: Colors.blueAccent,
          elevation: 4,
          shadowColor: Colors.blueAccent.withOpacity(0.3),
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(48),
            child: Container(
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 8,
                    spreadRadius: 1,
                  ),
                ],
              ),
              child: const TabBar(
                indicatorWeight: 3,
                indicatorSize: TabBarIndicatorSize.label,
                indicatorColor: Colors.white,
                labelStyle: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
                unselectedLabelColor: Colors.white70,
                tabs: [
                  Tab(icon: Icon(Icons.chat_bubble), text: 'Chats'),
                  Tab(icon: Icon(Icons.call), text: 'Calls'),
                  Tab(icon: Icon(Icons.translate), text: 'Translate'),
                  Tab(icon: Icon(Icons.accessibility), text: 'Access'),
                ],
              ),
            ),
          ),
        ),
        body: TabBarView(
          children: [
            _buildAnimatedTabContent(
              context: context,
              icon: Icons.chat_bubble_outlined,
              title: "Your Conversations",
              description: "Start chatting with friends and family",
              color: Colors.blue,
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ChatListPage()),
                );
              },
            ),
            _buildAnimatedTabContent(
              context: context,
              icon: Icons.call_outlined,
              title: "Call History",
              description: "Make new calls or check your history",
              color: Colors.green,
            ),
            _buildAnimatedTabContent(
              context: context,
              icon: Icons.translate_outlined,
              title: "Translation Tools",
              description: "Convert speech or text between languages",
              color: Colors.orange,
            ),
            _buildAnimatedTabContent(
              context: context,
              icon: Icons.accessibility_outlined,
              title: "Accessibility Features",
              description: "Customize for your needs",
              color: Colors.purple,
            ),
          ],
        ),
        floatingActionButton: ScaleTransition(
          scale: AlwaysStoppedAnimation(1),
          child: FloatingActionButton(
            backgroundColor: Colors.blueAccent,
            elevation: 4,
            onPressed: () {
              Navigator.push(
                context,
                PageRouteBuilder(
                  transitionDuration: const Duration(milliseconds: 500),
                  pageBuilder: (_, __, ___) => const NewChatPage(),
                  transitionsBuilder: (_, animation, __, child) {
                    return FadeTransition(
                      opacity: animation,
                      child: child,
                    );
                  },
                ),
              );
            },
            child: const Icon(Icons.message, size: 28),
          ),
        ),
      ),
    );
  }

  Widget _buildAnimatedTabContent({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String description,
    required Color color,
    VoidCallback? onPressed,
  }) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 500),
            curve: Curves.easeInOut,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              shape: BoxShape.circle,
              border: Border.all(color: color.withOpacity(0.3), width: 2),
            ),
            child: Icon(
              icon,
              size: 50,
              color: color,
            ),
          ),
          const SizedBox(height: 30),
          AnimatedDefaultTextStyle(
            duration: const Duration(milliseconds: 300),
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.grey[800],
            ),
            child: Text(title),
          ),
          const SizedBox(height: 15),
          AnimatedOpacity(
            duration: const Duration(milliseconds: 500),
            opacity: 0.8,
            child: Text(
              description,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey[600],
              ),
            ),
          ),
          const SizedBox(height: 40),
          AnimatedScale(
            duration: const Duration(milliseconds: 300),
            scale: 1,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: color,
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                elevation: 4,
              ),
              onPressed: onPressed,
              child: const Text("Get Started"),
            ),
          ),
        ],
      ),
    );
  }
}

class ChatListPage extends StatelessWidget {
  const ChatListPage({super.key});

  final List<String> dummyNames = const [
    "Alice",
    "Bob",
    "Charlie",
    "Diana",
    "Ethan",
    "Fiona",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Chats"),
        backgroundColor: Colors.blueAccent,
      ),
      body: ListView.builder(
        itemCount: dummyNames.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: const CircleAvatar(child: Icon(Icons.person)),
            title: Text(dummyNames[index]),
            subtitle: const Text("Tap to open chat"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ChatScreen(name: dummyNames[index]),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class ChatScreen extends StatelessWidget {
  final String name;

  const ChatScreen({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    final TextEditingController controller = TextEditingController();

    return Scaffold(
      appBar: AppBar(
        title: Text(name),
        backgroundColor: Colors.blueAccent,
      ),
      body: Column(
        children: [
          const Expanded(
            child: Center(child: Text("No messages yet")),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
            color: Colors.grey[100],
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: controller,
                    decoration: const InputDecoration(
                      hintText: "Type a message...",
                      border: InputBorder.none,
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.send, color: Colors.blueAccent),
                  onPressed: () {
                    // Handle send (you can add stateful logic later)
                    controller.clear();
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class NewChatPage extends StatelessWidget {
  const NewChatPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("New Chat"),
        backgroundColor: Colors.blueAccent,
      ),
      body: const Center(
        child: Text("New Chat Screen Content"),
      ),
    );
  }
}
