import 'package:flutter/material.dart';

import '../../../domain/entities/standing/standing_entity.dart';
import 'standing_entry_row.dart';

class StandingTable extends StatelessWidget {
  const StandingTable({
    required this.standing,
    super.key,
  });

  final StandingEntity standing;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Cabeçalho
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Text(
                standing.name,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: theme.colorScheme.onSurface,
                ),
              ),
              const SizedBox(width: 5),
              Text(
                '(${standing.seasonDisplay})',
                style: TextStyle(
                  fontSize: 14,
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),

        // Cabeçalho da tabela
        Container(
          color: theme.colorScheme.surfaceContainerHighest,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            children: [
              SizedBox(
                width: 40,
                child: _HeaderCell(label: 'POS'),
              ),
              const SizedBox(width: 8),
              SizedBox(
                width: 40,
                child: _HeaderCell(
                  label: '',
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _HeaderCell(label: 'EQUIPE'),
              ),
              const SizedBox(width: 12),
              _HeaderCell(label: 'J'),
              const SizedBox(width: 4),
              _HeaderCell(label: 'V'),
              const SizedBox(width: 4),
              _HeaderCell(label: 'E'),
              const SizedBox(width: 4),
              _HeaderCell(label: 'D'),
              const SizedBox(width: 4),
              _HeaderCell(label: 'SG'),
              const SizedBox(width: 8),
              _HeaderCell(label: 'PTS'),
            ],
          ),
        ),

        // Registros
        Expanded(
          child: ListView.builder(
            itemCount: standing.entries.length,
            itemBuilder: (_, index) {
              final entry = standing.entries[index];

              return StandingEntryRow(
                entry: entry,
              );
            },
          ),
        ),

        // Legenda
        Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Legenda',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 16,
                runSpacing: 8,
                children: [
                  const _LegendItem(label: 'J', description: 'Jogos'),
                  const _LegendItem(label: 'V', description: 'Vitórias'),
                  const _LegendItem(label: 'E', description: 'Empates'),
                  const _LegendItem(label: 'D', description: 'Derrotas'),
                  const _LegendItem(label: 'SG', description: 'Saldo de Gols'),
                  const _LegendItem(label: 'PTS', description: 'Pontos'),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _HeaderCell extends StatelessWidget {
  const _HeaderCell({
    required this.label,
  });

  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Text(
      label,
      textAlign: TextAlign.center,
      style: TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.bold,
        color: theme.colorScheme.onSurfaceVariant,
      ),
    );
  }
}

class _LegendItem extends StatelessWidget {
  const _LegendItem({
    required this.label,
    required this.description,
  });

  final String label;
  final String description;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.bold,
            color: theme.colorScheme.primary,
          ),
        ),
        const SizedBox(width: 4),
        Text(
          description,
          style: TextStyle(
            fontSize: 11,
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}
