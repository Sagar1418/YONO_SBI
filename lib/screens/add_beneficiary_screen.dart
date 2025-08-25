// lib/screens/add_beneficiary_screen.dart

import 'package:flutter/material.dart';
import '../routes.dart';

class AddBeneficiaryScreen extends StatefulWidget {
  @override
  _AddBeneficiaryScreenState createState() => _AddBeneficiaryScreenState();
}

class _AddBeneficiaryScreenState extends State<AddBeneficiaryScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final _nameCtrl    = TextEditingController(text: 'Harsh');
  final _accCtrl     = TextEditingController(text: '81135642135211');
  final _confirmCtrl = TextEditingController(text: '81135642135211');
  final _ifscCtrl    = TextEditingController(text: 'HDFC0004125');
  final _nickCtrl    = TextEditingController(text: 'Bhanu');

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _nameCtrl.dispose();
    _accCtrl.dispose();
    _confirmCtrl.dispose();
    _ifscCtrl.dispose();
    _nickCtrl.dispose();
    super.dispose();
  }

  void _onNext() {
    Navigator.pushNamed(context, Routes.transferFlow);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // ─── Deep Curved Header ────────────────────────────────────
          Container(
            height: 280,
            width: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.deepPurple, Colors.purpleAccent],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(200),
                bottomRight: Radius.circular(200),
              ),
            ),
            child: SafeArea(
              child: Stack(
                children: [
                  // Back arrow
                  Positioned(
                    left: 16,
                    top: 12,
                    child: IconButton(
                      icon: Icon(Icons.arrow_back, color: Colors.white),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                  // Title
                  Positioned(
                    top: 12,
                    left: 0,
                    right: 0,
                    child: Center(
                      child: Text(
                        'Add New Beneficiary',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  // Help icon in white circle
                  Positioned(
                    right: 16,
                    top: 12,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      padding: EdgeInsets.all(6),
                      child: Icon(Icons.help_outline, color: Colors.deepPurple),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ─── Avatar Overlap ───────────────────────────────────────
          Transform.translate(
            offset: Offset(0, -40),
            child: CircleAvatar(
              radius: 40,
              backgroundImage: AssetImage('assets/avatar.png'),
            ),
          ),

          // ─── Tab Bar ───────────────────────────────────────────────
          Container(
            color: Colors.white,
            child: TabBar(
              controller: _tabController,
              indicatorColor: Colors.deepPurple,
              indicatorWeight: 3,
              labelColor: Colors.deepPurple,
              unselectedLabelColor: Colors.grey[600],
              tabs: [
                Tab(text: 'SBI Account'),
                Tab(text: 'Other Bank Account'),
              ],
            ),
          ),

          // ─── Form Fields ─────────────────────────────────────────
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: TabBarView(
                controller: _tabController,
                children: [
                  _BeneficiaryForm(
                    nameCtrl: _nameCtrl,
                    accCtrl: _accCtrl,
                    confirmCtrl: _confirmCtrl,
                    ifscCtrl: _ifscCtrl,
                    nickCtrl: _nickCtrl,
                  ),
                  _BeneficiaryForm(
                    nameCtrl: _nameCtrl,
                    accCtrl: _accCtrl,
                    confirmCtrl: _confirmCtrl,
                    ifscCtrl: _ifscCtrl,
                    nickCtrl: _nickCtrl,
                  ),
                ],
              ),
            ),
          ),

          // ─── Bottom Buttons ──────────────────────────────────────
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    style: OutlinedButton.styleFrom(
                      minimumSize: Size(double.infinity, 48),
                      side: BorderSide(color: Colors.deepPurple),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Text('Cancel', style: TextStyle(color: Colors.deepPurple)),
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _onNext,
                    style: ElevatedButton.styleFrom(
                      minimumSize: Size(double.infinity, 48),
                      backgroundColor: Colors.deepPurple,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Text('Next'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _BeneficiaryForm extends StatelessWidget {
  final TextEditingController nameCtrl;
  final TextEditingController accCtrl;
  final TextEditingController confirmCtrl;
  final TextEditingController ifscCtrl;
  final TextEditingController nickCtrl;

  const _BeneficiaryForm({
    required this.nameCtrl,
    required this.accCtrl,
    required this.confirmCtrl,
    required this.ifscCtrl,
    required this.nickCtrl,
  });

  @override
  Widget build(BuildContext context) {
    Widget field(String label, TextEditingController ctrl,
        {TextInputType keyboard = TextInputType.text, Widget? suffix}) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: TextStyle(color: Colors.grey[700])),
          SizedBox(height: 4),
          TextField(
            controller: ctrl,
            keyboardType: keyboard,
            decoration: InputDecoration(
              suffix: suffix,
              border: OutlineInputBorder(),
              isDense: true,
              contentPadding:
                  EdgeInsets.symmetric(vertical: 12, horizontal: 12),
            ),
          ),
        ],
      );
    }

    return ListView(
      children: [
        SizedBox(height: 8),
        field('Beneficiary Name*', nameCtrl),
        SizedBox(height: 12),
        field('Account Number*', accCtrl, keyboard: TextInputType.number),
        SizedBox(height: 12),
        field('Confirm Account Number*', confirmCtrl,
            keyboard: TextInputType.number),
        SizedBox(height: 12),
        field('IFSC Code*', ifscCtrl,
            suffix: Text('Verified', style: TextStyle(color: Colors.green))),
        SizedBox(height: 12),
        field('Nick Name*', nickCtrl),
        SizedBox(height: 16),
        GestureDetector(
          onTap: () {},
          child: Text('Read Important Information',
              style: TextStyle(color: Colors.blue)),
        ),
        SizedBox(height: 24),
      ],
    );
  }
}
