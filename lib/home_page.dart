import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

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
            // Balance Card
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Container(
                padding: const EdgeInsets.all(16.0),
                decoration: BoxDecoration(
                  color: Colors.blue,
                  borderRadius: BorderRadius.circular(16.0),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Total Balance', style: TextStyle(color: Colors.white)),
                    const SizedBox(height: 8.0),
                    const Text('\$8,945.32', style: TextStyle(color: Colors.white, fontSize: 32.0, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 16.0),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        Text('Savings: \$5,500', style: TextStyle(color: Colors.white)),
                        Text('Last 30 days: +\$300', style: TextStyle(color: Colors.white)),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            // Action Buttons
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildActionButton(Icons.swap_horiz, 'Transfer'),
                  _buildActionButton(Icons.payment, 'Pay Bills'),
                  _buildActionButton(Icons.link, 'Invest'),
                ],
              ),
            ),
            // Recent Transactions
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Recent Transactions', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18.0)),
                  TextButton(onPressed: () {}, child: const Text('View All')),
                ],
              ),
            ),
            _buildTransactionItem(Icons.movie, 'Netflix Subscripti...', 'Entertainment • Today', '-\$19.99'),
            _buildTransactionItem(Icons.coffee, 'Coffee Shop', 'Food & Drink • Today', '-\$4.50'),
            _buildTransactionItem(Icons.attach_money, 'Salary Deposit', 'Income • Yesterday', '+\$3500.00'),
            _buildTransactionItem(Icons.shopping_cart, 'Grocery Store', 'Shopping • Yesterday', '-\$55.80'),
            _buildTransactionItem(Icons.shopping_cart, 'Amazon Purchase', 'Shopping • 2 days ago', '-\$120.45'),
          ],
        ),
      ),
    );
  }
  
  Widget _buildActionButton(IconData icon, String label) {
    return Column(
      children: [
        CircleAvatar(
          radius: 30,
          backgroundColor: Colors.grey[200],
          child: Icon(icon, size: 30, color: Colors.black),
        ),
        const SizedBox(height: 8.0),
        Text(label),
      ],
    );
  }
  
  Widget _buildTransactionItem(IconData icon, String title, String subtitle, String amount) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              CircleAvatar(
                backgroundColor: Colors.grey[200],
                child: Icon(icon, color: Colors.black),
              ),
              const SizedBox(width: 16.0),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
                  Text(subtitle, style: const TextStyle(color: Colors.grey)),
                ],
              ),
            ],
          ),
          Text(amount, style: TextStyle(fontWeight: FontWeight.bold, color: amount.startsWith('+') ? Colors.green : Colors.red)),
        ],
      ),
    );
  }}
