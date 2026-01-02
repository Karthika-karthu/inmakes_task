import 'package:flutter/material.dart';

import 'follow_up_screen.dart';
import 'payment_completed_screen.dart';
import 'sale_closed_screen.dart';

class StatusScreen extends StatefulWidget {
  const StatusScreen({super.key});

  @override
  State<StatusScreen> createState() => _StatusScreenState();
}

class _StatusScreenState extends State<StatusScreen> {
  int selectedIndex = 0;

  final List<Widget> screens = const [
    FollowUpScreen(),
    PaymentCompletedScreen(),
    SaleClosedScreen(),
  ];

  String get title {
    if (selectedIndex == 0) return "Follow Up";
    if (selectedIndex == 1) return "Payment Completed";
    return "Sale Closed";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),

      
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: Text(
          title,
          style: const TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: const [
          Icon(Icons.search, color: Colors.green),
          SizedBox(width: 12),
        ],
      ),

      
      body: Column(
        children: [
          _topStatusIcons(),
          Expanded(child: screens[selectedIndex]),
        ],
      ),
    );
  }

  
  Widget _topStatusIcons() {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _statusIcon(Icons.refresh, 0),
          _statusIcon(Icons.credit_card, 1),
          _statusIcon(Icons.check_circle, 2),
        ],
      ),
    );
  }

  Widget _statusIcon(IconData icon, int index) {
    final isActive = selectedIndex == index;

    return GestureDetector(
      onTap: () => setState(() => selectedIndex = index),
      child: Icon(
        icon,
        size: 26,
        color: isActive ? Colors.green : Colors.grey,
      ),
    );
  }
}
