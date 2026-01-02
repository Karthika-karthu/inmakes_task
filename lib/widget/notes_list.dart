import 'package:flutter/material.dart';

class NotesList extends StatelessWidget {
  const NotesList({super.key});

  @override
  Widget build(BuildContext context) {
    final notes = [
      {
        "type": "Call",
        "note": "Client asked to call back tomorrow.",
        "time": "02 Feb 2022 • 06:14 PM",
        "icon": Icons.call,
      },
      {
        "type": "Message",
        "note": "Sent course details via WhatsApp.",
        "time": "01 Feb 2022 • 04:10 PM",
        "icon": Icons.message,
      },
      {
        "type": "Meeting",
        "note": "Discussed payment options.",
        "time": "30 Jan 2022 • 11:30 AM",
        "icon": Icons.meeting_room,
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Notes",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),

        ...notes.map(
          (n) => _noteCard(
            icon: n["icon"] as IconData,
            title: n["type"] as String,
            note: n["note"] as String,
            time: n["time"] as String,
          ),
        ),
      ],
    );
  }

  Widget _noteCard({
    required IconData icon,
    required String title,
    required String note,
    required String time,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 36,
            width: 36,
            decoration: BoxDecoration(
              color: Colors.green.shade50,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: Colors.green),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      time,
                      style: const TextStyle(
                        fontSize: 11,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  note,
                  style: const TextStyle(fontSize: 13),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
