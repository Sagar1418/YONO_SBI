// lib/screens/cards_screen.dart

import 'package:flutter/material.dart';

class CardsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [

            // ─── Gradient Header ────────────────────────────────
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
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,  // ← left & right
                                    children: [
                                      Image.asset('assets/sbi_logo.png', width: 40, height: 40),
                                      Text(
                                        'VISA',
                                        style: TextStyle(
                                          color: Colors.black87,
                                          fontSize: 16,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ],
                                  ),
                              SizedBox(height: 20),
                          Row(
                            children: [
                              Text('Card No.', style: TextStyle(color: Colors.grey)),
                              SizedBox(width: 8),
                              Text('XXXX XXXX XXXX XXXX',
                                  style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold, fontSize: 16)),
                              Spacer(),
                              Icon(Icons.visibility_off, color: Colors.grey),
                            ],
                          ),
                          SizedBox(height: 20),
                             Row(
                            children: [
                              Text('Valid till.', style: TextStyle(color: Colors.grey)),
                              SizedBox(width: 8),
                              Text('XX/XX',
                                  style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold, fontSize: 16)),
                              Spacer(),
                              Icon(Icons.visibility_off, color: Colors.grey),
                            ],
                          ),
                          SizedBox(height: 20),
                          Row(
                            children: [
                              Text('CVV', style: TextStyle(color: Colors.grey)),
                              SizedBox(width: 8),
                              Text('XXX',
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

          SizedBox(height: 25),
            // ─── Section Title ──────────────────────────────────
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Text('Cards', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ),
            SizedBox(height: 8),

            // ─── Actions Grid ──────────────────────────────────
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: GridView.count(
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                crossAxisCount: 4,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 0.8,
                children: const [
                  _CardAction(Icons.credit_card,   'Manage Debit\nCard'),
                  _CardAction(Icons.request_page,  'Debit Card\nRequest'),
                  _CardAction(Icons.block,         'Block Debit\nCard'),
                  _CardAction(Icons.pin,           'Set Debit\nCard Pin'),
                  _CardAction(Icons.add_card,      'Apply for\nCredit Card'),
                  _CardAction(Icons.credit_card,   'Virtual Debit\nCard'),
                  _CardAction(Icons.link,          'Link\nCards'),
                  _CardAction(Icons.link_off,      'De-link\nCards'),
                ],
              ),
            ),

            SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

class _CardAction extends StatelessWidget {
  final IconData icon;
  final String label;
  const _CardAction(this.icon, this.label);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: EdgeInsets.all(12),
          decoration: BoxDecoration(

            
            borderRadius: BorderRadius.circular(12),
            boxShadow: [BoxShadow(color: Colors.grey.shade300, blurRadius: 4, offset: Offset(2,2))],
          ),
          child: Icon(icon, size: 32, color: Colors.deepPurple),
        ),
        SizedBox(height: 8),
        Text(label, textAlign: TextAlign.center, style: TextStyle(fontSize: 12)),
      ],
    );
  }
}
