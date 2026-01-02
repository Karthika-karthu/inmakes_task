import 'package:flutter/material.dart';

class StatusSheet extends StatelessWidget {
  const StatusSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      shrinkWrap: true,
      children: const [
        ListTile(title: Text("Phone Switched Off")),
        ListTile(title: Text("Didn't Pickup")),
        ListTile(title: Text("Success")),
        ListTile(title: Text("Option 4")),
      ],
    );
  }
}
