import 'package:flutter/material.dart';

class CoreBottomNav extends StatefulWidget {
  final int currentIndex;
  final Function(int) onTap;

  const CoreBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  State<CoreBottomNav> createState() => _CoreBottomNavState();
}

class _CoreBottomNavState extends State<CoreBottomNav> {
  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: widget.currentIndex,
      onTap: widget.onTap,
      selectedItemColor: Colors.green,
      unselectedItemColor: Colors.grey,
      type: BottomNavigationBarType.fixed,
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: 'Home',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.receipt_long),
          label: 'Pesanan',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.chat),
          label: 'Chat',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person),
          label: 'Profil',
        ),
      ],
    );
  }
}
