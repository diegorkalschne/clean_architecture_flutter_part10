import 'package:flutter/material.dart';

import '../../../domain/entities/standing-entry/standing_entry_entity.dart';

class StandingEntryRow extends StatelessWidget {
  const StandingEntryRow({
    required this.entry,
    super.key,
  });

  final StandingEntryEntity entry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final team = entry.team;
    final stats = entry.stats;

    return Container(
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: theme.colorScheme.surfaceContainerHighest,
            width: 1,
          ),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            // Posição
            SizedBox(
              width: 40,
              child: Text(
                '${entry.stats.position}',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: theme.colorScheme.primary,
                ),
              ),
            ),
            const SizedBox(width: 8),

            // Logo do time
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: Image.network(
                team.logo,
                height: 40,
                width: 40,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) {
                  return Container(
                    height: 40,
                    width: 40,
                    decoration: BoxDecoration(
                      color: theme.colorScheme.surfaceContainer,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: const Icon(Icons.sports_soccer, size: 20),
                  );
                },
              ),
            ),
            const SizedBox(width: 12),

            // Nome do time
            Expanded(
              child: Text(
                team.displayName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: theme.colorScheme.onSurface,
                ),
              ),
            ),
            const SizedBox(width: 12),

            // Estatísticas
            _StatBox(label: 'J', value: '${stats.gamesPlayed}'),
            const SizedBox(width: 4),
            _StatBox(label: 'V', value: '${stats.wins}'),
            const SizedBox(width: 4),
            _StatBox(label: 'E', value: '${stats.draws}'),
            const SizedBox(width: 4),
            _StatBox(label: 'D', value: '${stats.losses}'),
            const SizedBox(width: 4),
            _StatBox(label: 'SG', value: '${stats.goalDifference}'),
            const SizedBox(width: 8),

            // Pontuação
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: theme.colorScheme.primary,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                '${stats.points}',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: theme.colorScheme.onPrimary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatBox extends StatelessWidget {
  const _StatBox({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w500,
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: theme.colorScheme.onSurface,
          ),
        ),
      ],
    );
  }
}
