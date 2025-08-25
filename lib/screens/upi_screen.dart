// lib/screens/upi_screen.dart

import 'package:flutter/material.dart';

class UpiScreen extends StatelessWidget {
  // Helper to build each UPI/recharge icon+label
  Widget _buildItem({
    required Widget icon,
    required String label,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.shade300,
                  blurRadius: 4,
                  offset: Offset(2, 2),
                )
              ],
            ),
            child: Center(child: icon),
          ),
          SizedBox(height: 6),
          Text(label,
              textAlign: TextAlign.center, style: TextStyle(fontSize: 12)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          // ─── Gradient Header + Account Card ─────────────────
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
                          SizedBox(height: 25),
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

          // ─── UPI Section ───────────────────────────────────
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text('UPI',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ),
          ),
          SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10.0),
            child: GridView.count(
              crossAxisCount: 3,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              children: [
                _buildItem(
                  icon: Image.asset('assets/bhim_upi.png',
                      width: 30, height: 30),
                  label: 'Register',
                  onTap: () {},
                ),
                _buildItem(
                  icon: Icon(Icons.qr_code_scanner,
                      size: 32, color: Colors.deepPurple),
                  label: 'Scan QR',
                  onTap: () {},
                ),
                _buildItem(
                  icon: Icon(Icons.person_search,
                      size: 32, color: Colors.deepPurple),
                  label: 'Pay Contacts',
                  onTap: () {},
                ),
                _buildItem(
                  icon: Icon(Icons.check_circle_outline,
                      size: 32, color: Colors.deepPurple),
                  label: 'Approve Req',
                  onTap: () {},
                ),
                _buildItem(
                  icon: Icon(Icons.request_quote,
                      size: 32, color: Colors.deepPurple),
                  label: 'Request Money',
                  onTap: () {},
                ),
              ],
            ),
          ),

          SizedBox(height: 8),

          // ─── Recharge & Bills Section ───────────────────────
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Align(
                alignment: Alignment.centerLeft,
                child: Text('Recharge & Bills',
                    style:
                        TextStyle(fontSize: 18, fontWeight: FontWeight.bold))),
          ),
          SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: GridView.count(
              crossAxisCount: 4,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              children: [
                _buildItem(
                  icon:
                      Icon(Icons.phone_android, size: 28, color: Colors.deepPurple),
                  label: 'Prepaid',
                ),
                _buildItem(
                  icon: Icon(Icons.phone_iphone,
                      size: 28, color: Colors.deepPurple),
                  label: 'Postpaid',
                ),
                _buildItem(
                  icon: Icon(Icons.tv, size: 28, color: Colors.deepPurple),
                  label: 'DTH',
                ),
                _buildItem(
                  icon:
                      Icon(Icons.phone, size: 28, color: Colors.deepPurple),
                  label: 'Landline',
                ),
              ],
            ),
          ),

          SizedBox(height: 8),
        ],
      ),
    );
  }
}
