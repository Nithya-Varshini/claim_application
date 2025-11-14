import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ClaimDetailsPage extends StatelessWidget {
  const ClaimDetailsPage({super.key});

  Color getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case "approved":
      case "money credited":
        return Colors.green;
      case "rejected":
      case "disqualified":
        return Colors.red;
      case "action required":
      case "additional document required":
        return Colors.orange;
      default:
        return const Color(0xFF4E6E81);
    }
  }

  bool isRejectedStatus(String status) {
    return status.toLowerCase().contains("disqualified") ||
        status.toLowerCase().contains("rejected");
  }

  @override
  Widget build(BuildContext context) {
    final args = Get.arguments ?? {};

    final String referenceId = args["referenceId"] ?? "N/A";
    final String department = args["department"] ?? "N/A";
    final String currentStatus = args["currentStatus"] ?? "";
    final List timeline = args["timeline"] ?? [];

    final lastStatus =
        timeline.isNotEmpty
            ? timeline.last["status"].toString().toLowerCase()
            : "";

    // -------------------------
    // BOTTOM BUTTON CONDITIONS
    // -------------------------
    Widget? bottomButton;

    if (lastStatus.contains("additional document required")) {
      bottomButton = buildBottomButton(
        label: "Submit Additional Documents",
        color: Colors.orange.shade700,
        onPressed: () {},
      );
    } else if (lastStatus.contains("money credited")) {
      bottomButton = buildBottomButton(
        label: "Details on Claim Received",
        color: Colors.green.shade700,
        onPressed: () {},
      );
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),

      appBar: AppBar(
        title: Text("Ref: $referenceId"),
        backgroundColor: const Color(0xFF4E6E81),
      ),

      // ---------------------------------------
      // BOTTOM BUTTON
      // ---------------------------------------
      bottomNavigationBar: bottomButton,

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // STATUS + DEPARTMENT
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: getStatusColor(currentStatus).withOpacity(0.15),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                currentStatus.toUpperCase(),
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: getStatusColor(currentStatus),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              department,
              style: const TextStyle(
                fontSize: 16,
                color: Color(0xFF555B6A),
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 20),

            // Reference ID Card
            buildReferenceCard(referenceId),

            const SizedBox(height: 30),

            const Text(
              "Claim Status Timeline",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF2E3B4E),
              ),
            ),

            const SizedBox(height: 16),

            // FULL TIMELINE
            Column(
              children:
                  timeline.map((item) {
                    bool rejected = isRejectedStatus(item["status"]);
                    return buildTimelineTile(item, rejected, timeline.last);
                  }).toList(),
            ),

            // ---------------------------------------------------------
            // DISQUALIFICATION REASONS (only if rejected)
            // ---------------------------------------------------------
            if (isRejectedStatus(lastStatus)) ...[
              const SizedBox(height: 20),
              const Text(
                "Reason for Disqualification",
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.red,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),

              buildReasonPoint("Mismatch in submitted documents"),
              buildReasonPoint("Incorrect bank details"),
              buildReasonPoint("Invalid claim type"),
            ],
          ],
        ),
      ),
    );
  }

  // -------------------------------------------------------------------
  // REASON TILE
  // -------------------------------------------------------------------
  Widget buildReasonPoint(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          const Icon(Icons.error, color: Colors.red, size: 18),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(color: Colors.red, fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }

  // -------------------------------------------------------------------
  // TIMELINE TILE
  // -------------------------------------------------------------------
  Widget buildTimelineTile(item, bool rejected, lastItem) {
    bool isLast = item == lastItem;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            // DOT
            Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                color: rejected ? Colors.red : const Color(0xFF4E6E81),
                shape: BoxShape.circle,
              ),
            ),

            // LINE (hide for last item)
            if (!isLast)
              Container(width: 2, height: 45, color: Colors.grey.shade300),
          ],
        ),
        const SizedBox(width: 12),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                item["status"] ?? "",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: rejected ? Colors.red : const Color(0xFF2E3B4E),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                item["date"] ?? "",
                style: TextStyle(
                  fontSize: 13,
                  color: rejected ? Colors.red.shade300 : Colors.black45,
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ],
    );
  }

  // -------------------------------------------------------------------
  // REFERENCE CARD WIDGET
  // -------------------------------------------------------------------
  Widget buildReferenceCard(String referenceId) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Reference ID",
              style: TextStyle(color: Color(0xFF4E6E81), fontSize: 14),
            ),
            const SizedBox(height: 8),
            Text(
              referenceId,
              style: const TextStyle(
                fontSize: 20,
                color: Color(0xFF2E3B4E),
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              "Use this reference ID for all conversations regarding your claim.",
              style: TextStyle(color: Colors.black54, fontSize: 13),
            ),
          ],
        ),
      ),
    );
  }

  // -------------------------------------------------------------------
  // BOTTOM BUTTON
  // -------------------------------------------------------------------
  Widget buildBottomButton({
    required String label,
    required Color color,
    required VoidCallback onPressed,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            blurRadius: 6,
            offset: const Offset(0, -2),
            color: Colors.black.withOpacity(0.08),
          ),
        ],
      ),
      child: SizedBox(
        height: 52,
        width: double.infinity,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: color,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          onPressed: onPressed,
          child: Text(
            label,
            style: const TextStyle(fontSize: 16, color: Colors.white),
          ),
        ),
      ),
    );
  }
}
