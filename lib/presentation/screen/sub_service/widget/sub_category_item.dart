import 'package:flutter/material.dart';
import 'package:service_app/presentation/widget/custom_card.dart';

class SubCategoryItem extends StatelessWidget {
  final String iconData;
  final String title;
  final String description;
  final bool isFavorite;
  final VoidCallback? onFavoriteTap;
  final VoidCallback? onTap;
  final Color? backgroundColor;

  const SubCategoryItem({
    super.key,
    required this.iconData,
    required this.title,
    required this.description,
    this.isFavorite = false,
    this.onFavoriteTap,
    this.onTap,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;

    return CustomCard(
      backgroundColor: backgroundColor,
      margin: const EdgeInsets.symmetric(horizontal: 16),
      onTap: onTap,
      padding: const EdgeInsets.all(12.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          CustomCard(
            padding: EdgeInsets.all(6),
            borderRadius: 28,
            backgroundColor: Colors.white.withValues(alpha: .1),
            child: Image.network(
              iconData,
              errorBuilder: (context, error, stackTrace) {
                return const Icon(Icons.error);
              },
              width: 28,
              height: 28,
            ),
          ),
          const SizedBox(width: 12),

          // Middle: Title and Description
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  title,
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: textTheme.bodySmall?.copyWith(color: Colors.white70),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),

          // Right: Fav icon and ">" icon
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              SizedBox(
                // To ensure consistent height for IconButton
                height: 30,
                width: 30,
                child: IconButton(
                  padding: EdgeInsets.zero,
                  iconSize: 22,
                  icon: Icon(
                    isFavorite ? Icons.favorite : Icons.favorite_border,
                    color: isFavorite
                        ? theme.colorScheme.error
                        : Colors.white70,
                  ),
                  onPressed: onFavoriteTap,
                ),
              ),
              const SizedBox(height: 8), // Spacing between fav and chevron
              SizedBox(
                height: 30,
                width: 30,
                child: CircleAvatar(
                  radius: 15,
                  backgroundColor: theme.colorScheme.secondary.withValues(
                    alpha: 0.1,
                  ),
                  child: Icon(
                    Icons.chevron_right,
                    size: 20,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
