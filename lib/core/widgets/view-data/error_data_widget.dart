import 'package:flutter/material.dart';

class ErrorDataWidget extends StatelessWidget {
  const ErrorDataWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Center(
      child: Text(
        'Ocorreu um erro ao carregar os dados',
        textAlign: TextAlign.center,
        style: TextStyle(
          color: theme.colorScheme.onSurfaceVariant,
          fontSize: 16,
        ),
      ),
    );
  }
}
