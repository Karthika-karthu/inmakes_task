import 'package:flutter/material.dart';
import '../model/lead_model.dart';
import '../widget/status_sheet.dart';
import '../widget/payment_status_sheet.dart';
import '../widget/add_notes_sheet.dart';
import '../widget/notes_list.dart';

class LeadDetailsScreen extends StatelessWidget {
  final Lead lead;

  const LeadDetailsScreen({
    super.key,
    required this.lead,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),

      // APP BAR 
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Lead Details",
          style: TextStyle(color: Colors.black),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),

      // BODY 
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // PROFILE CARD
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  const CircleAvatar(
                    radius: 36,
                    backgroundColor: Colors.grey,
                    child: Icon(Icons.person, size: 40, color: Colors.white),
                  ),
                  const SizedBox(height: 12),

                  Text(
                    lead.name,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 6),

                  Text(
                    "Created on ${lead.date}",
                    style: const TextStyle(color: Colors.grey),
                  ),

                  const SizedBox(height: 14),

                  // ACTION ICONS
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _actionBtn(Icons.message, Colors.green),
                      const SizedBox(width: 12),
                      _actionBtn(Icons.call, Colors.orange),
                      const SizedBox(width: 12),
                      _actionBtn(Icons.email, Colors.blue),
                    ],
                  ),

                  const SizedBox(height: 16),

                  // ADD NOTE BUTTON
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        minimumSize: const Size(double.infinity, 48),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      onPressed: () async {
                        final result = await showModalBottomSheet(
                          context: context,
                          isScrollControlled: true,
                          backgroundColor: Colors.transparent,
                          builder: (_) => const AddNotesSheet(),
                        );

                        if (result != null) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("Note added successfully"),
                            ),
                          );
                        }
                      },
                      child: const Text("Add Note"),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // DETAILS SECTION 
            _infoTile(
              context,
              title: "Status",
              value: "Phone Switched Off",
              onTap: () {
                showModalBottomSheet(
                  context: context,
                  backgroundColor: Colors.transparent,
                  builder: (_) => const StatusSheet(),
                );
              },
            ),

            _infoTile(
              context,
              title: "Payment Status",
              value: "Partial Payment",
              onTap: () {
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  backgroundColor: Colors.transparent,
                  builder: (_) => const PaymentStatusSheet(),
                );
              },
            ),

            _infoTile(
              context,
              title: "Email",
              value: "markus@gmail.com",
            ),
            _infoTile(
              context,
              title: "Phone",
              value: "+91 9876543210",
            ),
            _infoTile(
              context,
              title: "Source",
              value: "Instagram",
            ),

            const SizedBox(height: 16),

            // NOTES LIST 
            const NotesList(),
          ],
        ),
      ),
    );
  }

  

  Widget _actionBtn(IconData icon, Color color) {
    return Container(
      height: 44,
      width: 44,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(icon, color: Colors.white),
    );
  }

  Widget _infoTile(
    BuildContext context, {
    required String title,
    required String value,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                title,
                style: const TextStyle(color: Colors.grey),
              ),
            ),
            Text(
              value,
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
            if (onTap != null) ...[
              const SizedBox(width: 6),
              const Icon(Icons.keyboard_arrow_down),
            ],
          ],
        ),
      ),
    );
  }
}
