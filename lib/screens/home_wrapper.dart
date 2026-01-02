import 'package:flutter/material.dart';

import 'dashboard_screen.dart';
import 'lead_list_screen.dart';
import 'status_screen.dart';
import 'profile_screen.dart';

class HomeWrapper extends StatefulWidget {
  const HomeWrapper({super.key});

  @override
  State<HomeWrapper> createState() => _HomeWrapperState();
}

class _HomeWrapperState extends State<HomeWrapper> {
  int _currentIndex = 0;

  late final List<Widget> _screens;

  @override
  void initState() {
    super.initState();

    _screens = const [
      DashboardScreen(),   // index 0
      LeadsListScreen(),   // index 1
      StatusScreen(),      // index 2
      ProfileScreen(),     // index 3
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          setState(() => _currentIndex = index);
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home,
            color: Colors.green,),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.list,
             color: Colors.green,
             ),
            label: "Leads",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bar_chart,
             color: Colors.green,
             ),
            label: "Status",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person,
             color: Colors.green,
             ),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}
