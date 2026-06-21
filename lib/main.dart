import 'package:flutter/material.dart';
import 'screens/orders_page.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const AtlasErpApp());
}

class AtlasErpApp extends StatelessWidget {
  const AtlasErpApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Atlas ERP',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const OrdersPage(),
    );
  }
}
