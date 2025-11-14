import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final List<Map<String, String>> insuranceList = [
    {'name': 'Health Secure Plan', 'provider': 'HDFC ERGO', 'sum': '₹5,00,000'},
    {
      'name': 'Life Shield Policy',
      'provider': 'ICICI Prudential',
      'sum': '₹10,00,000',
    },
    {'name': 'Travel Protect', 'provider': 'Tata AIG', 'sum': '₹3,00,000'},
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  // Insurance Card (Now Clickable)
  Widget _buildInsuranceCard(Map<String, String> insurance) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () {
          Get.toNamed(
            '/responsivetable',
            arguments: {
              'insuranceName': 'Health Secure Plan',
              'insuranceProvider': 'ABC Insurance',
              'sum': '₹5,00,000',
            },
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              const Icon(Icons.policy, color: Color(0xFF4E6E81), size: 40),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      insurance['name']!,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF2E3B4E),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      "Provider: ${insurance['provider']!}",
                      style: const TextStyle(color: Colors.grey),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "Primary Sum Insured: ${insurance['sum']!}",
                      style: const TextStyle(color: Color(0xFF4E6E81)),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward_ios, color: Colors.grey, size: 18),
            ],
          ),
        ),
      ),
    );
  }

  // Claim Option Tiles
  Widget _buildClaimOption(String title, IconData icon, Color color) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () {
          Get.toNamed('/customtable');
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
          child: Row(
            children: [
              CircleAvatar(
                radius: 28,
                backgroundColor: color.withOpacity(0.15),
                child: Icon(icon, color: color, size: 30),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF2E3B4E),
                  ),
                ),
              ),
              const Icon(Icons.arrow_forward_ios_rounded, color: Colors.grey),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7FA),
      appBar: AppBar(
        backgroundColor: const Color(0xFF4E6E81),
        title: const Text(
          'Insurance Dashboard',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
        ),
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.white,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white70,
          labelStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
          tabs: const [
            Tab(text: 'Insurances', icon: Icon(Icons.shield_outlined)),
            Tab(text: 'Claims', icon: Icon(Icons.assignment)),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // INSURANCE TAB
          ListView.builder(
            itemCount: insuranceList.length,
            itemBuilder: (context, index) {
              return _buildInsuranceCard(insuranceList[index]);
            },
          ),

          // CLAIMS TAB
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              _buildClaimOption(
                'Cashless Claims',
                Icons.credit_card,
                Colors.green,
              ),
              _buildClaimOption(
                'Reimbursement Claims',
                Icons.receipt_long,
                Colors.blue,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
