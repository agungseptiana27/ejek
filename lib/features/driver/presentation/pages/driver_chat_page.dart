import 'package:flutter/material.dart';

class DriverChatPage extends StatelessWidget {
  const DriverChatPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Chat Customer'),
        backgroundColor: Colors.green,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          ListTile(
            leading: CircleAvatar(child: Icon(Icons.person)),
            title: Text('Agung'),
            subtitle: Text('Bang bisa kurang?'),
            trailing: Text('12:30'),
          ),
        ],
      ),
    );
  }
}
