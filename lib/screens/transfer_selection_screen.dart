// lib/screens/transfer_selection_screen.dart

import 'package:flutter/material.dart';
import '../routes.dart';

class TransferSelectionScreen extends StatelessWidget {
  // Dummy list of saved beneficiaries
  final List<String> _saved = [
    'Sagar kumar',
    'Deepak Soni',
    'Ashwini Yadav',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ─── Gradient Header ─────────────────────────────────────
      body: Column(
        children: [
          Container(
            height: 220,
            width: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.deepPurple, Colors.purpleAccent],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.vertical(
                bottom: Radius.circular(40),
              ),
            ),
            child: SafeArea(
              child: Stack(
                children: [
                  Positioned(
                    left: 8,
                    top: 8,
                    child: IconButton(
                      icon: Icon(Icons.arrow_back, color: Colors.white),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                  Positioned(
                    right: 8,
                    top: 8,
                    child: Icon(Icons.help_outline, color: Colors.white),
                  ),
                  Center(
                    child: Text(
                      'Bank Transfer',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          SizedBox(height: 16),

          // ─── “Choose Saved Beneficiary” Pill ─────────────────────
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.deepPurple),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                'Choose Saved Beneficiary',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.deepPurple),
              ),
            ),
          ),

          SizedBox(height: 15),

          // ─── Search Bar ─────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search beneficiary',
                prefixIcon: Icon(Icons.search, color: Colors.deepPurple),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ),

          SizedBox(height: 15),

          // ─── List of Saved Beneficiaries ────────────────────────
          Expanded(
            child: ListView.separated(
              padding: EdgeInsets.symmetric(horizontal: 16),
              itemCount: _saved.length,
              separatorBuilder: (_, __) => SizedBox(height: 8),
              itemBuilder: (context, i) {
                return Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 2,
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundImage: AssetImage('assets/avatar.png'),
                    ),
                    title: Text(_saved[i]),
                    trailing: Icon(Icons.chevron_right, color: Colors.grey),
                    onTap: () {
                      // navigate into your transfer flow
                      Navigator.pushNamed(context, Routes.transferFlow);
                    },
                  ),
                );
              },
            ),
          ),

          // ─── “Add New Beneficiary” Button ───────────────────────
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 24),
            child: SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () {
                  Navigator.pushNamed(context, Routes.addBenef);
                },
                icon: Icon(Icons.person_add, color: Colors.deepPurple),
                label: Text(
                  'Add New Beneficiary',
                  style: TextStyle(color: Colors.deepPurple),
                ),
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: Colors.deepPurple),
                  padding: EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8)),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
