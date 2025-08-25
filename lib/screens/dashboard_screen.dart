// lib/screens/dashboard_screen.dart

import 'package:flutter/material.dart';
import '../widgets/bottom_nav.dart';
import 'upi_screen.dart';
import 'cards_screen.dart';
import 'help_feedback_screen.dart';
import 'settings_screen.dart';

class DashboardScreen extends StatefulWidget {
  @override
  _DashboardScreenState createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedIndex = 0;

  static final List<Widget> _pages = <Widget>[
    _DashboardContent(),   // Banking
    CardsScreen(),         // Cards
    UpiScreen(),           // Scan & Pay (UPI)
    HelpFeedbackScreen(),  // Help & Feedback
    SettingsScreen(),      // Settings
  ];

  void _onNavTapped(int index) => setState(() => _selectedIndex = index);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNav(
        currentIndex: _selectedIndex,
        onTap: _onNavTapped,
      ),
    );
  }
}

class _DashboardContent extends StatelessWidget {
  Widget serviceItem(IconData icon, String label, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(color: Colors.grey.shade300, blurRadius: 4, offset: Offset(2, 2))
              ],
            ),
            padding: EdgeInsets.all(12),
            child: Icon(icon, size: 28, color: Colors.deepPurple),
          ),
          SizedBox(height: 8),
          Text(label, textAlign: TextAlign.center, style: TextStyle(fontSize: 12)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [

          // ─── Gradient Header + Account Card ─────────────────────
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF7B1FA2), Color(0xFFD81B60)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              // increased radius here:
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(80),
                bottomRight: Radius.circular(80),
              ),
            ),
            padding: EdgeInsets.only(top: 48, left: 16, right: 16, bottom: 24),
            child: Column(
              children: [
                Row(
                  children: [
                    CircleAvatar(radius: 24, backgroundImage: AssetImage('assets/avatar.png')),
                    Spacer(),
                    Text(
                      'Yono SBI',
                      style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
                    ),
                    Spacer(),
                    Icon(Icons.notifications, color: Colors.white),
                  ],
                ),
                SizedBox(height: 25),

                // Overlapping account “card”
                Transform.translate(
                  offset: Offset(0, -24),
                  child: Material(
                    elevation: 4,
                    borderRadius: BorderRadius.circular(16),
                    color: Colors.white,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // single row with logo + welcome text
                          Row(
                            children: [
                              Image.asset('assets/sbi_logo.png', width: 40, height: 40),
                              SizedBox(width: 12),
                              Text(
                                'Welcome Sagar kumar',
                                style: TextStyle(color: Colors.black87, fontSize: 16, fontWeight: FontWeight.w500),
                              ),
                            ],
                          ),
                          SizedBox(height: 15),
                          Row(
                            children: [
                              Text('A/C No.', style: TextStyle(color: Colors.grey)),
                              SizedBox(width: 8),
                              Text('XXXXX8202',
                                  style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold, fontSize: 16)),
                              Spacer(),
                              Icon(Icons.visibility_off, color: Colors.grey),
                            ],
                          ),
                          SizedBox(height: 15),
                          Row(
                            children: [
                              Text('View Balance', style: TextStyle(color: Colors.grey)),
                              SizedBox(width: 8),
                              Text('₹54,867.38',
                                  style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold, fontSize: 18)),
                              Spacer(),
                              Icon(Icons.visibility_off, color: Colors.grey),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: 8),

          // ─── Banking Services Label ───────────────────────────
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Text(
              'Banking Services',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),

          SizedBox(height: 8),

          // ─── Services Grid ───────────────────────────────────
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: GridView.count(
              physics: NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              crossAxisCount: 4,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              children: [
                serviceItem(Icons.account_balance, 'Bank Transfer', () {
                  Navigator.pushNamed(context, '/transfer_selection');
                }),
                serviceItem(Icons.book, 'Passbook', () {}),
                serviceItem(Icons.attach_money, 'Loan', () {}),
                serviceItem(Icons.trending_up, 'Investment', () {}),
                serviceItem(Icons.security, 'Insurance', () {}),
                serviceItem(Icons.grid_view, 'More\nservices', () {}),
                serviceItem(Icons.credit_card, 'Cardless\nWithdrawal', () {}),
                serviceItem(Icons.place, 'ATM Locator', () {}),
              ],
            ),
          ),

          SizedBox(height: 24),

          // ─── Promotional Banner ────────────────────────────────
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset('assets/banner.png', height: 150, fit: BoxFit.cover),
            ),
          ),

          SizedBox(height: 20),
        ],
      ),
    );
  }
}
