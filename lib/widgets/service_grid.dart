import 'package:flutter/material.dart';

class ServiceGrid extends StatelessWidget {
  final List<_Service> _items = [
    _Service(Icons.account_balance,   'Bank Transfer'),
    _Service(Icons.book,              'Passbook'),
    _Service(Icons.attach_money,      'Loan'),
    _Service(Icons.trending_up,       'Investment'),
    _Service(Icons.security,          'Insurance'),
    _Service(Icons.receipt,           'Cheques'),
    _Service(Icons.credit_card,       'Cardless Withdrawal'),
    _Service(Icons.place,             'ATM Locator'),
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      physics: NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      crossAxisCount: 4,
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      children: _items.map((s) => _buildItem(s)).toList(),
    );
  }

  Widget _buildItem(_Service s) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [BoxShadow(color: Colors.grey.shade300, blurRadius: 4, offset: Offset(2,2))],
          ),
          padding: EdgeInsets.all(12),
          child: Icon(s.icon, size: 28, color: Colors.deepPurple),
        ),
        SizedBox(height: 8),
        Text(s.label, textAlign: TextAlign.center, style: TextStyle(fontSize: 12)),
      ],
    );
  }
}

class _Service {
  final IconData icon;
  final String label;
  _Service(this.icon, this.label);
}
