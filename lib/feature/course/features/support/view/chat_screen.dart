import 'package:flutter/material.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  static const String route = '/chat-screen';

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Chats')),
      drawer: const Drawer(
        child: Column(
          children: [
            DrawerHeader(child: CircleAvatar(radius: 50)),
            ListTile(title: Text('Admin')),
            ListTile(title: Text('User')),
            ListTile(title: Text('Super Admin')),
          ],
        ),
      ),
      body: ListView.builder(
        itemCount: 12,
        itemBuilder: (context, index) {
          return ListTile(
            leading: const CircleAvatar(),
            title: const Text('Admin'),
            subtitle: const Text('last chat'),
            trailing: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.all(5),
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.green,
                  ),
                  child: Text(
                    '${index * 2}',
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
                const Text('12:50 AM'),
              ],
            ),
          );
        },
      ),
    );
  }
}
