import 'package:flutter/material.dart';
import 'package:product_webapp/core/theme/app_colors.dart';
import 'package:product_webapp/core/widgets/web_layout_shell.dart';

class ResponsiveScreen extends StatelessWidget {
  final Widget mobileLayout;
  final Widget desktopLayout;
  final Widget? tabletLayout;
  final bool showAppBar;
  const ResponsiveScreen({
    super.key,
    required this.mobileLayout,
    required this.desktopLayout,
    this.tabletLayout,
    this.showAppBar = true
  });

  static const _tabletBreakpoint = 600;
  static const _desktopBreakpoint = 1024;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth >= _tabletBreakpoint) {
          final layout = constraints.maxWidth >= _desktopBreakpoint
              ? desktopLayout
              : (tabletLayout ?? desktopLayout);

          return WebLayoutShell(
            showAppBar: showAppBar,
            child: layout,
          );
        }

        return Scaffold(
          backgroundColor: AppColors.headerBackground,
          body: mobileLayout,
        );
      },
    );
  }
}
