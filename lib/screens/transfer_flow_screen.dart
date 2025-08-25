// lib/screens/transfer_flow_screen.dart

import 'package:flutter/material.dart';
import '../routes.dart';

class TransferFlowScreen extends StatefulWidget {
  @override
  _TransferFlowScreenState createState() => _TransferFlowScreenState();
}

class _TransferFlowScreenState extends State<TransferFlowScreen> {
  // Start at zero
  double _amount = 0.00;
  late TextEditingController _amountController;
  bool _isEditingAmount = false;

  final String _purpose = 'Family purpose';
  final List<String> _modes = ['IMPS 24×7 (Immediate)', 'NEFT', 'RTGS'];
  late String _selectedMode;
  final List<String> _accounts = ['A/c-8202, ₹54,867.38'];
  late String _selectedAccount;

  @override
  void initState() {
    super.initState();
    _amountController = TextEditingController(text: _amount.toStringAsFixed(2));
    _selectedMode = _modes.first;
    _selectedAccount = _accounts.first;
  }

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  void _finishEditing() {
    final parsed = double.tryParse(_amountController.text);
    if (parsed != null && parsed >= 0) {
      setState(() {
        _amount = parsed;
        _isEditingAmount = false;
      });
    } else {
      // Invalid input: revert to previous
      _amountController.text = _amount.toStringAsFixed(2);
      setState(() => _isEditingAmount = false);
    }
  }

  void _onNext() {
    Navigator.pushNamed(
      context,
      Routes.transactionPIN,
      arguments: _amount,
    );
  }

  @override
  Widget build(BuildContext context) {
    final amountWords = 'Rupees ${_amount.toStringAsFixed(2)} Only';

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: BackButton(color: Colors.black87),
        centerTitle: true,
        title: Text('Enter Amount', style: TextStyle(color: Colors.black87)),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(vertical: 16),
        child: Column(
          children: [
            // Beneficiary Gradient Card
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.deepPurple, Colors.purpleAccent],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                padding: EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: CircleAvatar(
                        radius: 32,
                        backgroundImage: AssetImage('assets/avatar.png'),
                      ),
                    ),
                    SizedBox(height: 16),
                    Text('Name - Sagar kumar',
                        style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600)),
                    SizedBox(height: 8),
                    Text('A/C No. - XXXXXX8202', style: TextStyle(color: Colors.white70)),
                    SizedBox(height: 4),
                    Text('Bank Name - Canara Bank', style: TextStyle(color: Colors.white70)),
                    SizedBox(height: 4),
                    Text('IFSC Code - CNRB0002590', style: TextStyle(color: Colors.white70)),
                  ],
                ),
              ),
            ),

            SizedBox(height: 24),

            // Caption toggles when editing
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  _isEditingAmount ? 'Enter Amount' : 'Amount',
                  style: TextStyle(color: Colors.grey[600]),
                ),
              ),
            ),
            SizedBox(height: 4),

            // Amount display or inline editor
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: _isEditingAmount
                  ? TextField(
                      controller: _amountController,
                      autofocus: true,
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                      keyboardType: TextInputType.numberWithOptions(decimal: true),
                      onSubmitted: (_) => _finishEditing(),
                      decoration: InputDecoration(
                        prefixText: '₹ ',
                        border: UnderlineInputBorder(),
                      ),
                    )
                  : GestureDetector(
                      onTap: () {
                        setState(() {
                          _isEditingAmount = true;
                          _amountController.text = _amount.toStringAsFixed(2);
                        });
                      },
                      child: Text(
                        '₹${_amount.toStringAsFixed(2)}',
                        style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                      ),
                    ),
            ),
            SizedBox(height: 4),
            Text(amountWords, style: TextStyle(color: Colors.grey)),

            SizedBox(height: 16),

            // Purpose pill
            Container(
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Text(_purpose, style: TextStyle(color: Colors.black87)),
            ),

            SizedBox(height: 24),

            // Mode & Account dropdowns
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text('Mode of Transfer*'),
                  SizedBox(height: 8),
                  DropdownButtonFormField<String>(
                    value: _selectedMode,
                    decoration: InputDecoration(
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8))),
                    items:
                        _modes.map((m) => DropdownMenuItem(value: m, child: Text(m))).toList(),
                    onChanged: (v) => setState(() => _selectedMode = v!),
                  ),
                  SizedBox(height: 16),
                  Text('Select Account*'),
                  SizedBox(height: 8),
                  DropdownButtonFormField<String>(
                    value: _selectedAccount,
                    decoration: InputDecoration(
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8))),
                    items:
                        _accounts.map((a) => DropdownMenuItem(value: a, child: Text(a))).toList(),
                    onChanged: (v) => setState(() => _selectedAccount = v!),
                  ),
                  SizedBox(height: 32),

                  // Cancel & Next
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => Navigator.pop(context),
                          style: OutlinedButton.styleFrom(
                            minimumSize: Size(double.infinity, 48),
                            side: BorderSide(color: Colors.deepPurple),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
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
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                          ),
                          child: Text('Next'),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 24),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
