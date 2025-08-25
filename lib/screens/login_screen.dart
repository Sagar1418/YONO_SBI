import 'package:flutter/material.dart';
import '../routes.dart';

class LoginScreen extends StatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // One controller & focus node per digit
  final List<TextEditingController> _controllers =
      List.generate(4, (_) => TextEditingController());
  final List<FocusNode> _focusNodes =
      List.generate(4, (_) => FocusNode());

  @override
  void initState() {
    super.initState();
    // Autofocus the first box when screen opens
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _focusNodes[0].requestFocus();
    });
  }

  @override
  void dispose() {
    _controllers.forEach((c) => c.dispose());
    _focusNodes.forEach((f) => f.dispose());
    super.dispose();
  }

  void _onChanged(String value, int index) {
    if (value.length == 1) {
      // Move to next box or submit if last
      if (index < 3) {
        _focusNodes[index + 1].requestFocus();
      } else {
        _submitPin();
      }
    } else if (value.isEmpty) {
      // If user cleared this box, move back
      if (index > 0) {
        _focusNodes[index - 1].requestFocus();
      }
    }
  }

  void _submitPin() {
    // Gather the pin
    final pin = _controllers.map((c) => c.text).join();
    // TODO: validate pin if you like
    Navigator.pushReplacementNamed(context, Routes.dashboard);
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      body: Column(children: [
        // ─── Gradient header ───────────────────────────────────
        Container(
          height: size.height * 0.6,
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
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(children: [
                // Top bar
               Row(
                children: [
                  IconButton(
                    icon: Icon(Icons.arrow_back, color: Colors.white),
                    onPressed: () => Navigator.pop(context),
                  ),
                  Spacer(),
                  IconButton(
                    icon: Icon(Icons.translate, color: Colors.white),  // << changed here
                    onPressed: () {
                      // TODO: launch your language/translate flow
                    },
                  ),
                ],
              ),

                Spacer(),

                // Logo

          // Inside your LoginScreen’s Column where you had the logo:

                Transform.translate(
                offset: Offset(0, -50),  // move up by 16 pixels (tweak as needed)
                child: Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                        BoxShadow(
                        color: Colors.black26,
                        blurRadius: 8,
                        offset: Offset(0, 4),
                        ),
                    ],
                    ),
                    child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Image.asset(
                        'assets/logo_sbi.png',
                        fit: BoxFit.cover,
                    ),
                    ),
                ),
                ),

                // Greeting & prompt
                Text(
                  'Welcome Sagar kumar',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 8),
                Text('Enter Login MPIN',
                    style: TextStyle(color: Colors.white70, fontSize: 16)),
                SizedBox(height: 50),

                // MPIN boxes
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: List.generate(4, (i) {
                    return SizedBox(
                      width: 50,
                      child: TextField(
                        controller: _controllers[i],
                        focusNode: _focusNodes[i],
                        keyboardType: TextInputType.number,
                        textAlign: TextAlign.center,
                        maxLength: 1,
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold),
                        decoration: InputDecoration(
                          counterText: '',
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.white70),
                            borderRadius: BorderRadius.circular(100),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.white),
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        onChanged: (val) => _onChanged(val, i),
                      ),
                    );
                  }),
                ),

                SizedBox(height: 50),
                Text('Forgot MPIN?', style: TextStyle(color: Colors.white)),
                Spacer(),

            Transform.translate(
                 offset: Offset(0, 100),
                // scale: 1.2, // 20% larger—tweak as you like
                child: GestureDetector(
                    onTap: _submitPin,
                    child: Container(
                    padding: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                        color: Colors.white24,
                        shape: BoxShape.circle,
                        boxShadow: [
                        BoxShadow(
                            color: Colors.black26,
                            blurRadius: 6,
                            offset: Offset(0, 3),
                        ),
                        ],
                    ),
                    child: Icon(Icons.fingerprint, size: 48, color: Colors.white),
                    ),
                ),
                ),
                SizedBox(height: 16),
              ]),
            ),
          ),
        ),

        // ─── Bottom quick actions ───────────────────────────────
    
          
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _ActionItem(
                    icon: Icons.account_balance, label: 'Open New\nSBI Account'),
                _ActionItem(icon: Icons.person_add, label: 'New\nyono Registration'),
                _ActionItem(icon: Icons.phone, label: 'Contact\nUs'),
              ],
            ),
          ),
        ),
      
      ]),
    );
  }
}

class _ActionItem extends StatelessWidget {
  final IconData icon;
  final String label;
  const _ActionItem({required this.icon, required this.label});
  @override
  Widget build(BuildContext context) {
    return Column(mainAxisSize: MainAxisSize.min, children: [
      Container(
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
                color: Colors.grey.shade300, blurRadius: 4, offset: Offset(2, 2))
          ],
        ),
        child: Icon(icon, size: 32, color: Colors.deepPurple),
      ),
      SizedBox(height: 8),
      Text(label, textAlign: TextAlign.center, style: TextStyle(fontSize: 12)),
    ]);
  }
}
