import 'package:flutter/material.dart';
import 'package:service_app/presentation/widget/custom_card.dart';

class MenuCard extends StatelessWidget {
  const MenuCard({
    super.key,
    required this.icon,
    required this.title,
    required this.gradient,
    required this.onTap,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final Gradient gradient;
  final VoidCallback onTap;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final TextTheme textTheme = theme.textTheme;

    return CustomCard(
      elevation: 0,
      padding: const EdgeInsets.all(16.0),
      margin: EdgeInsets.fromLTRB(16, 0, 16, 16),
      onTap: onTap,
      child: Row(
        children: [
          CustomCard(
            padding: const EdgeInsets.all(10.0),
            gradient: gradient,
            borderRadius: 8,
            child: Icon(icon, color: Colors.white, size: 24.0),
          ),
          const SizedBox(width: 16.0),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  title,
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                if (subtitle.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 4.0),
                    child: Text(
                      subtitle,
                      style: textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 16.0),
          Opacity(
            opacity: 0.2,
            child: Container(
              width: 24.0,
              height: 24.0,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: gradient,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
