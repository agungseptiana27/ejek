import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ChatPage extends StatelessWidget {
  const ChatPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Mock Data
    final List<Map<String, dynamic>> chats = [
      {
        'id': '1',
        'name': 'Budi - Driver',
        'message': 'Pesanan sudah sampai ya kak, ditunggu...',
        'time': '12:45',
        'unread': 2,
        'image': 'assets/images/driver.png', // Placeholder
        'isDriver': true,
      },
      {
        'id': '2',
        'name': 'Ayam Geprek Bensu',
        'message': 'Halo kak, mohon maaf untuk ayam dada h...',
        'time': '12:35',
        'unread': 0,
        'image': 'assets/images/store.png', // Placeholder
        'isDriver': false,
      },
      {
        'id': '3',
        'name': 'CS Ejojek',
        'message': 'Apakah ada yang bisa kami bantu?',
        'time': 'Kemarin',
        'unread': 0,
        'image': 'assets/images/cs.png', // Placeholder
        'isDriver': false,
      },
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        title: const Text(
          'Chat',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.search, color: Colors.black),
          ),
        ],
      ),
      body: ListView.separated(
        itemCount: chats.length,
        separatorBuilder: (context, index) => Divider(
          height: 1,
          color: Colors.grey[200],
          indent: 72,
        ),
        itemBuilder: (context, index) {
          final chat = chats[index];
          return ListTile(
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 8,
            ),
            onTap: () {
              context.push('/chat/detail');
            },
            leading: Stack(
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundColor: Colors.grey[200],
                  child: Icon(
                    chat['isDriver'] ? Icons.motorcycle : Icons.store,
                    color: Colors.grey[600],
                  ),
                ),
                if (chat['isDriver'])
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      padding: const EdgeInsets.all(2),
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.circle,
                        color: Colors.green,
                        size: 12,
                      ),
                    ),
                  ),
              ],
            ),
            title: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  chat['name'],
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                Text(
                  chat['time'],
                  style: TextStyle(
                    color: chat['unread'] > 0
                        ? Colors.green
                        : Colors.grey[500],
                    fontSize: 12,
                    fontWeight: chat['unread'] > 0
                        ? FontWeight.bold
                        : FontWeight.normal,
                  ),
                ),
              ],
            ),
            subtitle: Row(
              children: [
                Expanded(
                  child: Text(
                    chat['message'],
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: chat['unread'] > 0
                          ? Colors.black87
                          : Colors.grey[600],
                      fontWeight: chat['unread'] > 0
                          ? FontWeight.w500
                          : FontWeight.normal,
                    ),
                  ),
                ),
                if (chat['unread'] > 0)
                  Container(
                    margin: const EdgeInsets.only(left: 8),
                    padding: const EdgeInsets.all(6),
                    decoration: const BoxDecoration(
                      color: Colors.green,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      chat['unread'].toString(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}
