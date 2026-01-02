import 'package:flutter/material.dart';

class ChangeStatusSheet extends StatelessWidget {
  const ChangeStatusSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(22),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              height: 4,
              width: 40,
              margin: const EdgeInsets.only(bottom: 16),
              decoration: BoxDecoration(
                color: Colors.grey.shade400,
                borderRadius: BorderRadius.circular(10),
              ),
            ),

            
            const Text(
              "Choose status",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.black, 
              ),
            ),

            const SizedBox(height: 20),

            _item(context, "Phone Switched Off"),
            _divider(),
            _item(context, "Didn't Pickup"),
            _divider(),
            _item(context, "Success"),
            _divider(),
            _item(context, "Option 4"),
          ],
        ),
      ),
    );
  }

  Widget _item(BuildContext context, String text) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(
        text,
        style: const TextStyle(fontSize: 16),
      ),
      onTap: () {
        Navigator.pop(context, text); 
      },
    );
  }

  Widget _divider() {
    return Divider(
      height: 1,
      color: Colors.grey.shade300,
    );
  }
}
