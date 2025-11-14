import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ReimbursementPage extends StatefulWidget {
  const ReimbursementPage({super.key});

  @override
  State<ReimbursementPage> createState() => _ReimbursementPageState();
}

class _ReimbursementPageState extends State<ReimbursementPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final List<Map<String, dynamic>> activeClaims = [
    {
      "department": "Cardiology",
      "refId": "REF12345",
      "name": "Nithya Varshini",
      "appliedOn": "15 Feb 2025",
      "status": "claim submitted to insurer",
      "timeline": [
        {"status": "Claim created", "date": "15 Feb 2025"},
        {"status": "Document submitted", "date": "16 Feb 2025"},
        {"status": "Additional document required", "date": "17 Feb 2025"},
        {"status": "Document submitted", "date": "18 Feb 2025"},
        {"status": "Document review successful", "date": "19 Feb 2025"},
        {"status": "Claim submitted to insurer", "date": "20 Feb 2025"},
      ],
    },

    {
      "department": "Neurology",
      "refId": "REF77824",
      "name": "Arun Kumar",
      "appliedOn": "02 Feb 2025",
      "status": "additional document required",
      "timeline": [
        {"status": "Claim created", "date": "02 Feb 2025"},
        {"status": "Document submitted", "date": "03 Feb 2025"},
        {"status": "Additional document required", "date": "05 Feb 2025"},
      ],
    },

    {
      "department": "Pediatrics",
      "refId": "REF99887",
      "name": "Anusha",
      "appliedOn": "03 Feb 2025",
      "status": "document review successful",
      "timeline": [
        {"status": "Claim created", "date": "03 Feb 2025"},
        {"status": "Document submitted", "date": "04 Feb 2025"},
        {"status": "Additional document required", "date": "05 Feb 2025"},
        {"status": "Document submitted", "date": "06 Feb 2025"},
        {"status": "Document review successful", "date": "07 Feb 2025"},
      ],
    },
  ];

  final List<Map<String, dynamic>> draftClaims = [
    {
      "department": "Orthopedics",
      "refId": "REF98765",
      "name": "Arun Kumar",
      "updatedOn": "10 Feb 2025",
      "status": "draft",
      "timeline": [
        {"status": "Claim created", "date": "09 Feb 2025"},
        {"status": "Document submitted", "date": "10 Feb 2025"},
        {"status": "Draft saved", "date": "10 Feb 2025"},
      ],
    },
  ];

  final List<Map<String, dynamic>> pastClaims = [
    {
      "department": "General Medicine",
      "refId": "REF54321",
      "name": "Priya Sharma",
      "paidOn": "01 Jan 2025",
      "status": "paid",
      "timeline": [
        {"status": "Claim created", "date": "28 Dec 2024"},
        {"status": "Document submitted", "date": "29 Dec 2024"},
        {"status": "Additional document required", "date": "29 Dec 2024"},
        {"status": "Document submitted", "date": "30 Dec 2024"},
        {"status": "Document review successful", "date": "30 Dec 2024"},
        {"status": "Claim submitted to insurer", "date": "31 Dec 2024"},
        {"status": "Approval by the organization", "date": "31 Dec 2024"},
        {"status": "Claim approved", "date": "31 Dec 2024"},
        {"status": "Money credited", "date": "01 Jan 2025"},
      ],
    },
    {
      "department": "ENT",
      "refId": "REF11111",
      "name": "Kaviya",
      "paidOn": null,
      "status": "disqualified",
      "disqualified": true,
      "timeline": [
        {"status": "Claim created", "date": "05 Jan 2025"},
        {"status": "Document submitted", "date": "06 Jan 2025"},
        {"status": "Disqualified", "date": "07 Jan 2025"},
      ],
    },
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  // ------------------------------------
  // STATUS COLOR + LABEL MAPPING
  // ------------------------------------
  Map<String, dynamic> getStatus(String type, String rawStatus) {
    rawStatus = rawStatus.toLowerCase();
    if (type == "past") {
      if (rawStatus.contains("disqualified")) {
        return {"label": "Disqualified", "color": Colors.red.shade600};
      }
      return {"label": "Paid", "color": Colors.green.shade600};
    }

    if (type == "draft") {
      return {"label": "Draft", "color": Colors.grey.shade600};
    }

    if (rawStatus.contains("claim created") ||
        rawStatus.contains("document submitted")) {
      return {"label": "New", "color": Colors.blue.shade600};
    }

    if (rawStatus.contains("additional")) {
      return {"label": "Action Required", "color": Colors.orange.shade700};
    }

    if (rawStatus.contains("review") ||
        rawStatus.contains("submitted to insurer")) {
      return {"label": "Active", "color": Colors.purple.shade600};
    }

    if (rawStatus.contains("approved")) {
      return {"label": "Approved", "color": Colors.green.shade800};
    }

    return {"label": "Status", "color": Colors.blueGrey};
  }

  // ------------------------------------
  // CLAIM LIST TILE
  // ------------------------------------
  Widget buildClaimTile(Map<String, dynamic> claim, String type) {
    final status = getStatus(type, claim["status"] ?? "");

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.07),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // STATUS BADGE
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: status["color"].withOpacity(0.15),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              status["label"],
              style: TextStyle(
                color: status["color"],
                fontWeight: FontWeight.w600,
                fontSize: 13,
              ),
            ),
          ),

          const SizedBox(height: 14),

          // DEPARTMENT + REF ID
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                claim["department"] ?? "",
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF2E3B4E),
                ),
              ),
              Text(
                claim["refId"] ?? "",
                style: const TextStyle(fontSize: 14, color: Colors.black54),
              ),
            ],
          ),

          const SizedBox(height: 10),

          // PERSON NAME
          Row(
            children: [
              const Icon(Icons.person, size: 18, color: Colors.grey),
              const SizedBox(width: 8),
              Text(
                claim["name"] ?? "",
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),

          // DATE FIELD DEPENDING ON TYPE
          Row(
            children: [
              const Icon(Icons.calendar_month, size: 18, color: Colors.grey),
              const SizedBox(width: 8),
              Text(
                type == "active"
                    ? "Applied on: ${claim['appliedOn']}"
                    : type == "draft"
                    ? "Last updated: ${claim['updatedOn']}"
                    : "Paid on: ${claim['paidOn']}",
                style: TextStyle(fontSize: 14, color: Colors.grey.shade700),
              ),
            ],
          ),

          const SizedBox(height: 14),

          // VIEW DETAILS BUTTON
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: () {
                Get.toNamed(
                  "/sortabletable",
                  arguments: {
                    "referenceId": claim["refId"],
                    "department": claim["department"],
                    "currentStatus": claim["status"],
                    "timeline": claim["timeline"],
                  },
                );
              },
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "View Details",
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF4E6E81),
                    ),
                  ),
                  SizedBox(width: 4),
                  Icon(Icons.arrow_forward_ios, size: 14),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ------------------------------------
  // TAB CONTENT
  // ------------------------------------
  Widget buildTabContent(List<Map<String, dynamic>> claims, String type) {
    if (claims.isEmpty) {
      return const Center(
        child: Text(
          "No records found",
          style: TextStyle(fontSize: 16, color: Colors.black45),
        ),
      );
    }

    return ListView.builder(
      itemCount: claims.length,
      itemBuilder: (context, index) {
        return buildClaimTile(claims[index], type);
      },
    );
  }

  // ------------------------------------
  // MAIN UI
  // ------------------------------------
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Reimbursement Claims"),
        backgroundColor: const Color(0xFF4E6E81),
        bottom: TabBar(
          controller: _tabController,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white70,
          indicatorColor: Colors.white,
          tabs: const [
            Tab(text: "Active"),
            Tab(text: "Draft"),
            Tab(text: "Past"),
          ],
        ),
      ),

      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 8,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: SizedBox(
          width: double.infinity,
          height: 52,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF4E6E81),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            onPressed: () {
              // TODO: Navigate to create reimbursement page
            },
            child: const Text(
              "File New Reimbursement",
              style: TextStyle(fontSize: 16, color: Colors.white),
            ),
          ),
        ),
      ),

      body: TabBarView(
        controller: _tabController,
        children: [
          buildTabContent(activeClaims, "active"),
          buildTabContent(draftClaims, "draft"),
          buildTabContent(pastClaims, "past"),
        ],
      ),
    );
  }
}
