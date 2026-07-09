import 'package:flutter/material.dart';

import 'responsive.dart';

class ResponsiveScaffold extends StatelessWidget {
  final Widget body;
  final Widget? drawer;
  final PreferredSizeWidget? appBar;
  final Widget? navigationRail;

  const ResponsiveScaffold({
    super.key,
    required this.body,
    this.drawer,
    this.appBar,
    this.navigationRail,
  });

  @override
  Widget build(BuildContext context) {
    if (Responsive.isMobile(context)) {
      return Scaffold(
        appBar: appBar,
        drawer: drawer,
        body: body,
      );
    }

    return Scaffold(
      appBar: appBar,
      body: Row(
        children: [
          if (navigationRail != null) navigationRail!,
          Expanded(child: body),
        ],
      ),
    );
  }
}