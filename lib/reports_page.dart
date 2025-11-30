import 'package:flutter/material.dart';

class ReportsPage extends StatelessWidget {
  const ReportsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      const CircleAvatar(
                        backgroundColor: Colors.blue,
                        child: Text('S'),
                      ),
                      const SizedBox(width: 8.0),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text('Welcome back,'),
                          Text('Nayem Siddique', style: TextStyle(fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ],
                  ),
                  IconButton(
                    icon: const Icon(Icons.notifications),
                    onPressed: () {},
                  ),
                ],
              ),
            ),
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Text('Monthly Spending Report', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24.0)),
            ),
            // Total Expenses Card
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Container(
                padding: const EdgeInsets.all(16.0),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16.0),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.2),
                      spreadRadius: 2,
                      blurRadius: 5,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Total Expenses (Last 30 days)'),
                    const SizedBox(height: 8.0),
                    const Text('-\$1270.00', style: TextStyle(fontSize: 32.0, fontWeight: FontWeight.bold, color: Colors.red)),
                    const SizedBox(height: 8.0),
                    Row(
                      children: const [
                        Icon(Icons.arrow_upward, color: Colors.red, size: 16.0),
                        Text('Up 12% from last month', style: TextStyle(color: Colors.red)),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            // Spending Breakdown
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Text('Spending Breakdown', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18.0)),
            ),
            _buildSpendingItem('Food & Drink', '\$450.00 (35%)', 0.35, Colors.red),
            _buildSpendingItem('Shopping', '\$320.00 (25%)', 0.25, Colors.blue),
            _buildSpendingItem('Housing', '\$280.00 (22%)', 0.22, Colors.orange),
            _buildSpendingItem('Transport', '\$150.00 (12%)', 0.12, Colors.green),
            _buildSpendingItem('Other', '\$70.00 (6%)', 0.06, Colors.grey),
          ],
        ),
      ),
    );
  }
  
  Widget _buildSpendingItem(String category, String amount, double percentage, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(category, style: const TextStyle(fontWeight: FontWeight.bold)),
              Text(amount, style: const TextStyle(fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 8.0),
          LinearProgressIndicator(
            value: percentage,
            backgroundColor: Colors.grey[200],
            valueColor: AlwaysStoppedAnimation<Color>(color),
          ),
        ],
      ),
    );
  }}
