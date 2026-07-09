import 'package:flutter/material.dart';

class AppLogo extends StatelessWidget {
  final double size;

  const AppLogo({
    super.key,
    this.size = 90,
  });

  @override
  Widget build(BuildContext context) {
    return Icon(
      Icons.account_balance_wallet_rounded,
      size: size,
      color: const Color(0xFFFF6B00),
    );
  }
}