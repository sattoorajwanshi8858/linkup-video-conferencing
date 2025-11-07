import 'package:flutter/material.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => ChatScreenState();
}

class ChatScreenState extends State<ChatScreen> {
  final List<Map<String, dynamic>> chats = const [
    {
      'name': 'Team Channel',
      'lastMessage': 'Sarah: See you in the meeting!',
      'time': '10:30 AM',
      'unread': 3,
      'isGroup': true,
    },
    {
      'name': 'John Smith',
      'lastMessage': 'Thanks for the update',
      'time': 'Yesterday',
      'unread': 0,
      'isGroup': false,
    },
    {
      'name': 'Design Team',
      'lastMessage': 'Mike: New assets uploaded',
      'time': 'Dec 12',
      'unread': 1,
      'isGroup': true,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Chat'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {},
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: chats.length,
        itemBuilder: (context, index) {
          final chat = chats[index];
          return ListTile(
            leading: CircleAvatar(
              backgroundColor: chat['isGroup'] as bool
                  ? const Color(0xFFF59E0B)
                  : const Color(0xFF2563EB),
              child: Icon(
                chat['isGroup'] as bool ? Icons.people : Icons.person,
                color: Colors.white,
              ),
            ),
            title: Text(
              chat['name'] as String,
              style: TextStyle(
                fontWeight: (chat['unread'] as int) > 0 
                    ? FontWeight.bold 
                    : FontWeight.normal,
              ),
            ),
            subtitle: Text(
              chat['lastMessage'] as String,
              style: const TextStyle(
                color: Color(0xFF64748B),
              ),
            ),
            trailing: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  chat['time'] as String,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF64748B),
                  ),
                ),
                if ((chat['unread'] as int) > 0) ...[
                  const SizedBox(height: 4),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: const Color(0xFF2563EB),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      (chat['unread'] as int).toString(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
              ],
            ),
            onTap: () {
              // Navigate to chat detail
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.add_comment),
        backgroundColor: const Color(0xFF2563EB),
      ),
    );
  }
}