// lib/screens/transaction_pin_screen.dart

import 'package:flutter/material.dart';
import '../routes.dart';

class TransactionPinScreen extends StatefulWidget {
  @override
  _TransactionPinScreenState createState() => _TransactionPinScreenState();
}

class _TransactionPinScreenState extends State<TransactionPinScreen> {
  late double _amount;
  late String _amountInWords;
  final List<TextEditingController> _controllers =
      List.generate(6, (_) => TextEditingController());
  final List<FocusNode> _focusNodes =
      List.generate(6, (_) => FocusNode());

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final args = ModalRoute.of(context)!.settings.arguments;
    _amount = (args is double) ? args : 0.0;
    _amountInWords = 'Rupees ${_amount.toStringAsFixed(2)} Only';
    // autofocus first PIN box
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _focusNodes[0].requestFocus();
    });
  }

  @override
  void dispose() {
    for (var c in _controllers) c.dispose();
    for (var f in _focusNodes) f.dispose();
    super.dispose();
  }

  bool get _allFilled =>
      _controllers.every((c) => c.text.trim().isNotEmpty);

  void _onChanged(String v, int i) {
    if (v.length == 1 && i < 5) {
      _focusNodes[i + 1].requestFocus();
    } else if (v.isEmpty && i > 0) {
      _focusNodes[i - 1].requestFocus();
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      body: Column(
        children: [
          // ─── Taller gradient header with big bottom curve ───
          Container(
            height: 500, // increased height
            width: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.deepPurple, Colors.pinkAccent],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.vertical(
                bottom: Radius.circular(screenWidth),
              ),
            ),
            child: SafeArea(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Top row: back icon, (spacer), help icon
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: Row(
                      children: [
                        IconButton(
                          icon: Icon(Icons.arrow_back, color: Colors.white),
                          onPressed: () => Navigator.pop(context),
                        ),
                        Spacer(),
                        IconButton(
                          icon: Icon(Icons.help_outline, color: Colors.white),
                          onPressed: () {},
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 8),

                  // Title
                  Text(
                    'Transaction PIN',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  SizedBox(height: 40),

                  // Amount label
                  Text(
                    'Transfer amount',
                    style: TextStyle(color: Colors.white70, fontSize: 16),
                  ),
                  SizedBox(height: 24),

                  // Amount value
                  Text(
                    '₹${_amount.toStringAsFixed(2)}',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 4),

                  // Amount in words
                  Text(
                    _amountInWords,
                    style: TextStyle(color: Colors.white70),
                  ),
                  SizedBox(height: 40),

                  // Prompt
                  Text(
                    'Enter 6 digit PIN\ recevied on register mobile number',
                    style: TextStyle(color: Colors.white70),
                  ),
                  SizedBox(height: 40),

                  // PIN fields
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(6, (i) {
                      return Container(
                        width: 40,
                        margin: EdgeInsets.symmetric(horizontal: 6),
                        child: TextField(
                          controller: _controllers[i],
                          focusNode: _focusNodes[i],
                          autofocus: i == 0,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 24,
                              fontWeight: FontWeight.bold),
                          keyboardType: TextInputType.number,
                          maxLength: 1,
                          decoration: InputDecoration(
                            counterText: '',
                            enabledBorder: OutlineInputBorder(
                              borderSide:
                                  BorderSide(color: Colors.white70),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(color: Colors.white),
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          onChanged: (v) => _onChanged(v, i),
                        ),
                      );
                    }),
                  ),
                ],
              ),
            ),
          ),

          Spacer(),

          // ─── Cancel & Next buttons ────────────────────────────
          Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 16.0, vertical: 24),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    style: OutlinedButton.styleFrom(
                        minimumSize: Size(double.infinity, 48)),
                    child: Text('Cancel',
                        style: TextStyle(color: Colors.black87)),
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _allFilled
                        ? () => Navigator.pushNamed(
                              context,
                              Routes.transferSuccess,
                              arguments: _amount,
                            )
                        : null,
                    style: ElevatedButton.styleFrom(
                      minimumSize: Size(double.infinity, 48),
                      backgroundColor: _allFilled
                          ? Colors.deepPurple
                          : Colors.grey.shade300,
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
