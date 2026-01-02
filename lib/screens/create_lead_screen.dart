import 'package:flutter/material.dart';

class CreateLeadScreen extends StatefulWidget {
  const CreateLeadScreen({super.key});

  @override
  State<CreateLeadScreen> createState() => _CreateLeadScreenState();
}

class _CreateLeadScreenState extends State<CreateLeadScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController nameCtrl = TextEditingController();
  final TextEditingController phoneCtrl = TextEditingController();
  final TextEditingController emailCtrl = TextEditingController();

  String source = "Instagram";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),

      //APP BAR
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Create Lead",
          style: TextStyle(color: Colors.black),
        ),
      ),

      // BODY 
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              _input(
                controller: nameCtrl,
                label: "Name",
                hint: "Enter full name",
                validator: (v) =>
                    v == null || v.isEmpty ? "Name required" : null,
              ),

              _input(
                controller: phoneCtrl,
                label: "Phone",
                hint: "Enter phone number",
                keyboard: TextInputType.phone,
                validator: (v) =>
                    v == null || v.length < 10 ? "Invalid phone" : null,
              ),

              _input(
                controller: emailCtrl,
                label: "Email",
                hint: "Enter email",
                keyboard: TextInputType.emailAddress,
              ),

              const SizedBox(height: 12),

              // SOURCE DROPDOWN
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: DropdownButtonFormField<String>(
                  value: source,
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                    labelText: "Source",
                  ),
                  items: const [
                    DropdownMenuItem(
                        value: "Instagram", child: Text("Instagram")),
                    DropdownMenuItem(
                        value: "Facebook", child: Text("Facebook")),
                    DropdownMenuItem(
                        value: "Website", child: Text("Website")),
                    DropdownMenuItem(
                        value: "Referral", child: Text("Referral")),
                  ],
                  onChanged: (v) {
                    if (v != null) setState(() => source = v);
                  },
                ),
              ),

              const SizedBox(height: 24),

              // SAVE BUTTON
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
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      // Dummy save
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Lead created successfully"),
                        ),
                      );
                      Navigator.pop(context);
                    }
                  },
                  child: const Text("Save"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  //  INPUT 
  Widget _input({
    required TextEditingController controller,
    required String label,
    required String hint,
    TextInputType keyboard = TextInputType.text,
    String? Function(String?)? validator,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboard,
        validator: validator,
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          border: InputBorder.none,
        ),
      ),
    );
  }
}
