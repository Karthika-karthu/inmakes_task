import 'package:flutter/material.dart';

class AddNotesSheet extends StatefulWidget {
  const AddNotesSheet({super.key});

  @override
  State<AddNotesSheet> createState() => _AddNotesSheetState();
}

class _AddNotesSheetState extends State<AddNotesSheet> {
  final _noteCtrl = TextEditingController();

  String noteType = "Follow Up";

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 16,
        bottom: MediaQuery.of(context).viewInsets.bottom + 16,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              margin: const EdgeInsets.only(bottom: 16),
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),

          const Center(
            child: Text(
              "Add Notes",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
          ),

          const SizedBox(height: 16),

          
          _box(
            child: const Text(
              "02.02.2022 06:14 PM",
              style: TextStyle(color: Colors.grey),
            ),
          ),

          const SizedBox(height: 12),

          
          _box(
            child: DropdownButtonFormField<String>(
              value: noteType,
              decoration: const InputDecoration(
                labelText: "Note type",
                border: InputBorder.none,
              ),
              items: const [
                DropdownMenuItem(
                    value: "Follow Up", child: Text("Follow Up")),
                DropdownMenuItem(
                    value: "Payment", child: Text("Payment")),
                DropdownMenuItem(
                    value: "General", child: Text("General")),
              ],
              onChanged: (v) {
                if (v != null) setState(() => noteType = v);
              },
            ),
          ),

          const SizedBox(height: 12),

          
          _box(
            child: TextFormField(
              controller: _noteCtrl,
              maxLines: 4,
              decoration: const InputDecoration(
                labelText: "Note",
                hintText: "Type note here...",
                border: InputBorder.none,
              ),
            ),
          ),

          const SizedBox(height: 20),

          
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => Navigator.pop(context),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(double.infinity, 48),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: const Text("Close"),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Note saved")),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF062E3F),
                    minimumSize: const Size(double.infinity, 48),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: const Text("Save Note"),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _box({required Widget child}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFF6F7FB),
        borderRadius: BorderRadius.circular(14),
      ),
      child: child,
    );
  }
}
