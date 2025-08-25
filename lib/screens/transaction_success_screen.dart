// lib/screens/transaction_success_screen.dart

import 'package:flutter/material.dart';
import '../routes.dart';

class TransactionSuccessScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Pull the passed‐in amount (as a double) from the arguments
    final args = ModalRoute.of(context)!.settings.arguments;
    final double amount = (args is double) ? args : 0.0;
    final String amountStr = amount.toStringAsFixed(2);
    final String amountInWords = 'Rupees $amountStr Only';

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: Text('Transaction Successful',
            style: TextStyle(color: Colors.black)),
        automaticallyImplyLeading: false,
      ),
      body: Column(
        children: [
          SizedBox(height: 24),

          // ✅ Success icon
          Icon(Icons.check_circle, size: 64, color: Colors.green),
          SizedBox(height: 16),

          // ───────── Purple gradient panel ─────────
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.deepPurple, Colors.purpleAccent],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Column(
                  children: [
                    // Amount block
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 24, vertical: 24),
                      child: Column(
                        children: [
                          Text('Amount',
                              style: TextStyle(
                                  color: Colors.white70, fontSize: 14)),
                          SizedBox(height: 8),
                          Text('₹$amountStr',
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 28,
                                  fontWeight: FontWeight.bold)),
                          SizedBox(height: 4),
                          Text(amountInWords,
                              style: TextStyle(
                                  color: Colors.white70, fontSize: 14)),
                        ],
                      ),
                    ),

                    // White details card
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: Card(
                        margin: EdgeInsets.zero,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16)),
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              // Avatar + “To”
                              Center(
                                child: CircleAvatar(
                                  radius: 28,
                                  backgroundImage:
                                      AssetImage('assets/avatar.png'),
                                ),
                              ),
                              SizedBox(height: 12),
                              Text('To',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(color: Colors.grey)),
                              SizedBox(height: 8),
                              Text('Name - harsh',
                                  textAlign: TextAlign.center,
                                  style:
                                      TextStyle(fontWeight: FontWeight.bold)),
                              SizedBox(height: 4),
                              Text('A/C No. - XXXXXX8202',
                                  textAlign: TextAlign.center),
                              SizedBox(height: 4),
                              Text('Bank - Canara Bank',
                                  textAlign: TextAlign.center),
                              SizedBox(height: 4),
                              Text('IFSC - CNRB0002590',
                                  textAlign: TextAlign.center),

                              SizedBox(height: 16),
                              Divider(thickness: 1),

                              // “From” section
                              SizedBox(height: 8),
                              Text('From',
                                  style: TextStyle(color: Colors.grey)),
                              SizedBox(height: 4),
                              Text('XXXXXX8202',
                                  style:
                                      TextStyle(fontWeight: FontWeight.bold)),
                              SizedBox(height: 4),
                              Text('Transaction ID - HBCS546BH'),
                              SizedBox(height: 4),
                              Text('11:37PM, 13 Jul 2022'),

                              SizedBox(height: 16),
                              ElevatedButton.icon(
                                onPressed: () {
                                  // TODO: implement share logic
                                },
                                icon: Icon(Icons.share, color: Colors.black54),
                                label: Text('Share',
                                    style: TextStyle(color: Colors.black54)),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.grey.shade200,
                                  elevation: 0,
                                  minimumSize: Size(double.infinity, 44),
                                  shape: RoundedRectangleBorder(
                                      borderRadius:
                                          BorderRadius.circular(8)),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          Spacer(),

          // ───────── Home button ─────────
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: ElevatedButton(
              onPressed: () => Navigator.pushNamedAndRemoveUntil(
                  context, Routes.dashboard, (r) => false),
              child: Text('Home'),
              style: ElevatedButton.styleFrom(
                minimumSize: Size(double.infinity, 48),
                backgroundColor: Colors.blue,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
