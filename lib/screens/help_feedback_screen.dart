// lib/screens/help_feedback_screen.dart

import 'package:flutter/material.dart';

class HelpFeedbackScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Help & Feedback'),
        backgroundColor: Colors.deepPurple,
        centerTitle: true,
      ),
      body: ListView(
        padding: EdgeInsets.symmetric(vertical: 16, horizontal: 24),
        children: [
          // ─── FAQs ────────────────────────────────────────────
          Text('FAQs', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          SizedBox(height: 12),
          ExpansionTile(
            title: Text('How do I reset my MPIN?'),
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
                child: Text(
                  'Go to Settings → Security → Reset MPIN. '
                  'Follow the on-screen instructions and authenticate via OTP.',
                ),
              )
            ],
          ),
          ExpansionTile(
            title: Text('How can I view my transaction history?'),
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
                child: Text(
                  'On the Dashboard, tap your account card and select '
                  '“Transaction History” to see all recent transactions.',
                ),
              )
            ],
          ),
          ExpansionTile(
            title: Text('What is UPI and how do I use it?'),
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
                child: Text(
                  'UPI (Unified Payments Interface) lets you send/receive money '
                  'instantly. Register your VPA under UPI on the Scan & Pay tab.',
                ),
              )
            ],
          ),

          SizedBox(height: 24),

          // ─── Contact Us ─────────────────────────────────────
          Text('Contact Us', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          SizedBox(height: 12),
          ListTile(
            leading: Icon(Icons.email, color: Colors.deepPurple),
            title: Text('Email Support'),
            subtitle: Text('support@yono.com'),
            onTap: () {
              // TODO: launch email composer
            },
          ),
          ListTile(
            leading: Icon(Icons.phone, color: Colors.deepPurple),
            title: Text('Call Support'),
            subtitle: Text('+91-0123456789'),
            onTap: () {
              // TODO: initiate phone call
            },
          ),

          SizedBox(height: 24),

          // ─── Live Chat ───────────────────────────────────────
          Center(
            child: ElevatedButton.icon(
              icon: Icon(Icons.chat_bubble_outline),
              label: Text('Live Chat with Us'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                minimumSize: Size(double.infinity, 48),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              onPressed: () {
                // TODO: navigate to chat screen or SDK
              },
            ),
          ),
        ],
      ),
    );
  }
}
