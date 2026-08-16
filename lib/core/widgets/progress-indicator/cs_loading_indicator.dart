import 'package:flutter/material.dart';

class CsLoadingIndicator extends StatelessWidget {
  const CsLoadingIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Center(
      child: CircularProgressIndicator(
        color: theme.primaryColor,
      ),
    );
  }
}
