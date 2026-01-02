import 'package:flutter/material.dart';
import 'status_details_screen.dart';

class SaleClosedScreen extends StatelessWidget {
  const SaleClosedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: 3,
      itemBuilder: (context, index) {
        return GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const StatusDetailsScreen(),
              ),
            );
          },
          child: Container(
            margin: const EdgeInsets.only(bottom: 14),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                
                Row(
                  children: const [
                    Expanded(
                      child: Text(
                        "Markus Coralo",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Icon(Icons.chevron_right),
                  ],
                ),

                const SizedBox(height: 4),
                const Text(
                  "Product name",
                  style: TextStyle(color: Colors.grey),
                ),

                const SizedBox(height: 10),

                
                Row(
                  children: const [
                    Expanded(
                      child: Text(
                        "Email\nmarkus@gmail.com",
                        style: TextStyle(fontSize: 12),
                      ),
                    ),
                    Expanded(
                      child: Text(
                        "Phone number\n+91 9876543210",
                        style: TextStyle(fontSize: 12),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 8),

                Row(
                  children: const [
                    Expanded(
                      child: Text(
                        "Batch\n2021–2022",
                        style: TextStyle(fontSize: 12),
                      ),
                    ),
                    Expanded(
                      child: Text(
                        "Alt. Phone\n+91 9876543210",
                        style: TextStyle(fontSize: 12),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 8),

                const Text(
                  "Address\nHouse No 336B, Street name, Town, 688686",
                  style: TextStyle(fontSize: 12),
                ),

                const SizedBox(height: 10),

                
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF1F1F1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text(
                    "Created on 18-10-2021",
                    style: TextStyle(fontSize: 11),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
