import 'package:flutter/material.dart';
import 'package:service_app/domain/model/other/promotion.dart';
import 'package:service_app/presentation/utils/extension/context_extension.dart';
import 'package:service_app/presentation/utils/extension/date_extension.dart';
import 'package:service_app/presentation/utils/theme/app_color.dart';
import 'package:service_app/presentation/widget/custom_card.dart';

class OfferCard extends StatefulWidget {
  final Promotion promotion;
  final VoidCallback onClaimOffer;

  const OfferCard({
    super.key,

    required this.onClaimOffer,
    required this.promotion,
  });

  @override
  State<OfferCard> createState() => _OfferCardState();
}

class _OfferCardState extends State<OfferCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _opacityAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    )..repeat(reverse: true);

    _opacityAnimation = Tween<double>(begin: 0.2, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.linear,
      ), // Changed from Curves.easeInOut
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;

    return CustomCard(
      padding: const EdgeInsets.all(16),
      gradient: LinearGradient(
        colors: AppColors.gradientSecondary,
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Row(
            children: [
              const Icon(Icons.local_offer_outlined, color: Colors.white),
              const SizedBox(width: 8),
              Text(
                '${widget.promotion.title}',
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const Spacer(),
              const Icon(Icons.card_giftcard, color: Colors.white),
            ],
          ),
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'Limited time offer!',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: Colors.white70,
              ),
            ),
          ),
          const SizedBox(height: 18),
          FadeTransition(
            opacity: _opacityAnimation,
            child: Text(
              '${widget.promotion.percentage}%',
              style: theme.textTheme.headlineLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: Colors.white,
                fontSize: 36,
              ),
            ),
          ),

          const SizedBox(height: 8),
          Text(
            '${widget.promotion.subtitle}',
            style: theme.textTheme.titleMedium?.copyWith(color: Colors.white),
          ),
          const SizedBox(height: 4),
          Text(
            '${widget.promotion.subtext}',
            style: theme.textTheme.bodySmall?.copyWith(color: Colors.white70),
          ),
          const SizedBox(height: 24),
          CustomCard(
            borderRadius: 8,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            backgroundColor: Colors.white.withValues(alpha: 0.1),
            child: SizedBox(
              width: double.infinity,
              child: Center(
                child: Text(
                  'Valid until: ${widget.promotion.expiredAt?.format('MMMM dd yyyy')}',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: widget.onClaimOffer,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: AppColors.darkRed,
                padding: const EdgeInsets.symmetric(
                  horizontal: 32,
                  vertical: 12,
                ),
                textStyle: theme.textTheme.titleMedium?.copyWith(
                  color: AppColors.darkRed,
                  fontWeight: FontWeight.w700,
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.card_giftcard, color: AppColors.darkRed),
                  SizedBox(width: 8),
                  const Text('Claim Offer'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
