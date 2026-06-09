import 'package:flutter/material.dart';
import 'package:product_webapp/core/widgets/hexashop_header.dart';

class WebLayoutShell extends StatelessWidget {
  const WebLayoutShell({
    super.key,
    required this.child,
    this.showAppBar = true
  });

  final Widget child;
  final bool showAppBar;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: showAppBar ? const HexashopAppBar() : null,
      body: child,
    );
  }
}
