// lib/screens/services_screen.dart

import 'package:flutter/material.dart';
import '../widgets/bottom_nav.dart';
import '../widgets/service_grid.dart';
import '../routes.dart';

class ServicesScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // AppBar in your primary color
      appBar: AppBar(
        title: Text('Services'),
        backgroundColor: Colors.deepPurple,
        elevation: 0,
      ),

      // Body: grid of all banking services
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 16),
        child: ServiceGrid(),
      ),

      // Bottom navigation (Services is index 1)
      
    );
  }
}
