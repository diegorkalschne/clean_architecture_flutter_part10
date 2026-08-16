import 'package:flutter/material.dart';

import '../../../domain/entities/league/league_entity.dart';

class CardLeague extends StatelessWidget {
  const CardLeague({
    required this.league,
    this.onTap,
    super.key,
  });

  final LeagueEntity league;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          child: Row(
            children: [
              Image.network(
                league.logo,
                height: 60,
                width: 60,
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
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  league.name,
                ),
              ),

              if (onTap != null) ...[
                const SizedBox(width: 10),
                const Icon(
                  Icons.arrow_forward_ios,
                  size: 16,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
