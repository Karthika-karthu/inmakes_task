import 'package:flutter/material.dart';
import 'notifications_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  
  bool isNewLeadOn = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6F8),

      
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          "Hi Prijith",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.notifications_none, color: Colors.black),
                onPressed: () {
                  showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    backgroundColor: Colors.transparent,
                    builder: (_) => const NotificationsScreen(),
                  );
                },
              ),
              Positioned(
                right: 10,
                top: 10,
                child: Container(
                  height: 16,
                  width: 16,
                  decoration: const BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                  child: const Center(
                    child: Text(
                      "2",
                      style: TextStyle(color: Colors.white, fontSize: 10),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),

    
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  const Text(
                    "New Leads",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const Spacer(),

                  
                  Switch(
                    value: isNewLeadOn,
                    activeColor: Colors.green,
                    activeTrackColor: Colors.green.shade200,
                    onChanged: (value) {
                      setState(() {
                        isNewLeadOn = value;
                      });

                      
                      if (value) {
                        debugPrint("New Leads ON");
                      } else {
                        debugPrint("New Leads OFF");
                      }
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

          
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      _bigCard(
                        color: Colors.green,
                        icon: Icons.trending_up,
                        value: "14",
                        title: "Sales closed today",
                      ),
                      const SizedBox(width: 12),
                      _bigCard(
                        color: Colors.orange,
                        icon: Icons.trending_down,
                        value: "2",
                        title: "Cold leads",
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          children: const [
                            _smallRow(
                                title: "Payment links",
                                value: "14",
                                color: Colors.purple),
                            SizedBox(height: 12),
                            _smallRow(
                                title: "Expected sale",
                                value: "₹1,10,000",
                                color: Colors.green),
                            SizedBox(height: 12),
                            _smallRow(
                                title: "Pending target",
                                value: "₹10,000",
                                color: Colors.orange),
                          ],
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          children: const [
                            _smallRow(
                                title: "Partial Payment",
                                value: "4",
                                color: Colors.red),
                            SizedBox(height: 12),
                            _smallRow(
                                title: "Actual Sale",
                                value: "₹80,000",
                                color: Colors.blue),
                            SizedBox(height: 12),
                            _smallRow(
                                title: "Performance",
                                value: "90%",
                                color: Colors.amber),
                          ],
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),

            const SizedBox(height: 16),
            _graphCard("Performance", "90%"),
            const SizedBox(height: 16),
            _graphCard("This month", "₹36,000"),
          ],
        ),
      ),
    );
  }
}



Widget _bigCard({
  required Color color,
  required IconData icon,
  required String value,
  required String title,
}) {
  return Expanded(
    child: Container(
      height: 120,
      padding: const EdgeInsets.all(16),
      decoration:
          BoxDecoration(color: color, borderRadius: BorderRadius.circular(18)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            backgroundColor: Colors.white,
            child: Icon(icon, color: color),
          ),
          const Spacer(),
          Text(
            value,
            style: const TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold),
          ),
          Text(
            title,
            style: const TextStyle(color: Colors.white, fontSize: 12),
          ),
        ],
      ),
    ),
  );
}

class _smallRow extends StatelessWidget {
  final String title;
  final String value;
  final Color color;

  const _smallRow(
      {required this.title, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(
          radius: 14,
          // ignore: deprecated_member_use
          backgroundColor: color.withOpacity(0.2),
          child: Icon(Icons.star, size: 14, color: color),
        ),
        const SizedBox(width: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontSize: 11)),
            Text(value,
                style: const TextStyle(fontWeight: FontWeight.w600)),
          ],
        )
      ],
    );
  }
}

Widget _graphCard(String title, String value) {
  return Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(18),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title),
        const SizedBox(height: 6),
        Text(
          value,
          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 20),
        Container(
          height: 90,
          decoration: BoxDecoration(
            // ignore: deprecated_member_use
            color: Colors.green.withOpacity(0.15),
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ],
    ),
  );
}
