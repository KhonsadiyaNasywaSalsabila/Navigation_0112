import 'package:flutter/material.dart';
import 'package:navigation/main_layout.dart';

class HomePage extends StatefulWidget {
  final Map<String, dynamic>? recentOrders;

  const HomePage({super.key, this.recentOrders});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return MainLayout(
      title: 'Home',
      showAppBar: true,
      actions: [
        IconButton(
          icon: const Icon(Icons.logout_rounded),
          tooltip: 'Logout',
          onPressed: () {
            showDialog(
              context: context, 
              builder: (context) => AlertDialog(
                title: const Text('Logout'),
                content: const Text ('Are you sure you want to log out?'),
                actions: [
                  TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel'),),
                  ElevatedButton(onPressed: () {
                    Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);
                  }, 
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.redAccent,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('Logout'),
                  ),
                ],
              ),
            );
          },
        ),
      ],

      child: Container(),
    );
  }
}