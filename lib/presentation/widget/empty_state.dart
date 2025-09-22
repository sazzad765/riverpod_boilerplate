import 'package:flutter/cupertino.dart';
import 'package:service_app/gen/assets.gen.dart';
import 'package:service_app/presentation/utils/extension/context_extension.dart';

class EmptyState extends StatelessWidget {
  const EmptyState({super.key, this.icon, this.title, this.desc});

  final Widget? icon;
  final String? title;
  final String? desc;

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          icon ?? Assets.icons.icNoData.image(height: 150),
          const SizedBox(height: 20),
          Text(
            title ?? 'No Data Found!',
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          if (desc != null)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 50),
              child: Text(
                desc!,
                style: theme.textTheme.titleSmall,
                textAlign: TextAlign.center,
              ),
            ),
          const SizedBox(height: 100),
        ],
      ),
    );
  }
}
