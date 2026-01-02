import 'package:flutter/material.dart';
import '../model/lead_model.dart';
import 'lead_details_screen.dart';
import 'create_lead_screen.dart';
import '../widget/filter_sheet.dart';
import '../widget/status_sheet.dart';
import '../widget/payment_status_sheet.dart';

class LeadsListScreen extends StatefulWidget {
  const LeadsListScreen({super.key});

  @override
  State<LeadsListScreen> createState() => _LeadsListScreenState();
}

class _LeadsListScreenState extends State<LeadsListScreen> {
  bool showSearch = false;
  final TextEditingController searchCtrl = TextEditingController();

  late List<Lead> allLeads;
  late List<Lead> filteredLeads;

  @override
  void initState() {
    super.initState();

    // DUMMY DATA
    allLeads = List.generate(
      8,
      (index) => Lead(
        name: "Jestin Varghese",
        date: "18-10-2021",
        isNew: index % 2 == 0,
      ),
    );

    filteredLeads = List.from(allLeads);
  }

  // SEARCH
  void onSearch(String value) {
    setState(() {
      filteredLeads = allLeads
          .where(
            (lead) =>
                lead.name.toLowerCase().contains(value.toLowerCase()),
          )
          .toList();
    });
  }

  // FILTER
  void openFilter() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const FilterSheet(),
    );
  }

  // STATUS
  void openStatus() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => const StatusSheet(),
    );
  }

  // PAYMENT
  void openPayment() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const PaymentStatusSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),

      // APP BAR 
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        title: showSearch
            ? TextField(
                controller: searchCtrl,
                autofocus: true,
                onChanged: onSearch,
                decoration: const InputDecoration(
                  hintText: "Search leads",
                  border: InputBorder.none,
                ),
              )
            : const Text(
                "Leads",
                style: TextStyle(color: Colors.black),
              ),
        actions: [
          IconButton(
            icon: Icon(
              showSearch ? Icons.close : Icons.search,
              color: Colors.green,
            ),
            onPressed: () {
              setState(() {
                showSearch = !showSearch;
                searchCtrl.clear();
                filteredLeads = List.from(allLeads);
              });
            },
          ),
          IconButton(
            icon: const Icon(Icons.filter_list, color: Colors.green),
            onPressed: openFilter,
          ),
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const CreateLeadScreen(),
                ),
              );
            },
          ),
        ],
      ),

      // BODY
      body: ListView.builder(
        padding: const EdgeInsets.only(bottom: 20),
        itemCount: filteredLeads.length,
        itemBuilder: (context, index) {
          final lead = filteredLeads[index];

          return InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => LeadDetailsScreen(lead: lead),
                ),
              );
            },
            child: Container(
              margin: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 10,
              ),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          lead.name,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      if (lead.isNew)
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.green,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Text(
                            "New Lead",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      const SizedBox(width: 6),
                      const Icon(Icons.chevron_right),
                    ],
                  ),

                  const SizedBox(height: 6),

                  
                  Text(
                    "Created on ${lead.date}",
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.grey,
                    ),
                  ),

                  const SizedBox(height: 14),

                
                  Row(
                    children: [
                      _actionBtn(Icons.chat, Colors.green),
                      _actionBtn(Icons.call, Colors.orange),
                      _actionBtn(Icons.email, Colors.blue),
                      const Spacer(),
                      GestureDetector(
                        onTap: openStatus,
                        child: const Icon(Icons.keyboard_arrow_down),
                      ),
                    ],
                  ),

                  const SizedBox(height: 8),

                  
                  GestureDetector(
                    onTap: openPayment,
                    child: Row(
                      children: const [
                        Text(
                          "Payment Status",
                          style: TextStyle(color: Colors.grey),
                        ),
                        Spacer(),
                        Icon(Icons.keyboard_arrow_down),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  
  Widget _actionBtn(IconData icon, Color color) {
    return Container(
      margin: const EdgeInsets.only(right: 10),
      height: 44,
      width: 44,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(icon, color: Colors.white),
    );
  }
}
