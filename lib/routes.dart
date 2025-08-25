// lib/routes.dart

import 'package:flutter/widgets.dart';
import 'screens/splash_screen.dart';
import 'screens/login_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/transfer_selection_screen.dart';   // ← import it
import 'screens/add_beneficiary_screen.dart';
import 'screens/transfer_flow_screen.dart';
import 'screens/transaction_pin_screen.dart';
import 'screens/transaction_success_screen.dart';
import 'screens/cards_screen.dart';
import 'screens/services_screen.dart';
import 'screens/settings_screen.dart';

class Routes {
  static const splash             = '/';
  static const login              = '/login';
  static const dashboard          = '/dashboard';
  static const transferSelection  = '/transfer_selection';  // ← new
  static const addBenef           = '/add_beneficiary';
  static const transferFlow       = '/transfer';
  static const transactionPIN     = '/transaction_pin';
  static const transferSuccess    = '/transfer_success';
  static const cards              = '/cards';
  static const services           = '/services';
  static const settings           = '/settings';

  static Map<String, WidgetBuilder> getAll() {
    return {
      splash             : (_) => SplashScreen(),
      login              : (_) => LoginScreen(),
      dashboard          : (_) => DashboardScreen(),
      transferSelection  : (_) => TransferSelectionScreen(),  // ← new
      addBenef           : (_) => AddBeneficiaryScreen(),
      transferFlow       : (_) => TransferFlowScreen(),
      transactionPIN     : (_) => TransactionPinScreen(),
      transferSuccess    : (_) => TransactionSuccessScreen(),
      cards              : (_) => CardsScreen(),
      services           : (_) => ServicesScreen(),
      settings           : (_) => SettingsScreen(),
    };
  }
}
