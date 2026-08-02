import 'package:flutter/material.dart';
import '../core/theme/landing_colors.dart';
import 'gradient_button.dart';

class PricingCard extends StatelessWidget {
  const PricingCard({
    super.key,
    required this.tier,
    required this.price,
    required this.annualPrice,
    required this.period,
    required this.features,
    required this.ctaLabel,
    required this.onCta,
    this.isPopular = false,
    this.isAnnual = false,
    this.description,
  });

  final String tier;
  final String price;
  final String annualPrice;
  final String period;
  final List<String> features;
  final String ctaLabel;
  final VoidCallback onCta;
  final bool isPopular;
  final bool isAnnual;
  final String? description;

  @override
  Widget build(BuildContext context) {
    final displayPrice = isAnnual ? annualPrice : price;
    final displayPeriod = isAnnual ? '/mo, billed annually' : '/month';

    return Container(
      decoration: BoxDecoration(
        color: LandingColors.cardWhite,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isPopular ? LandingColors.accent : LandingColors.divider,
          width: isPopular ? 2 : 1,
        ),
        boxShadow: isPopular
            ? [
                BoxShadow(
                  color: LandingColors.accent.withOpacity(0.12),
                  blurRadius: 32,
                  offset: const Offset(0, 8),
                )
              ]
            : [],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (isPopular)
            Container(
              padding: const EdgeInsets.symmetric(vertical: 8),
              decoration: const BoxDecoration(
                gradient: LandingColors.brandGradient,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(18),
                  topRight: Radius.circular(18),
                ),
              ),
              child: const Center(
                child: Text(
                  'Most Popular',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ),
          Padding(
            padding: const EdgeInsets.all(28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  tier,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: LandingColors.textPrimary,
                  ),
                ),
                if (description != null) ...[
                  const SizedBox(height: 6),
                  Text(
                    description!,
                    style: const TextStyle(
                      fontSize: 14,
                      color: LandingColors.textSecondary,
                    ),
                  ),
                ],
                const SizedBox(height: 20),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      displayPrice,
                      style: const TextStyle(
                        fontSize: 40,
                        fontWeight: FontWeight.w800,
                        color: LandingColors.textPrimary,
                        letterSpacing: -1,
                      ),
                    ),
                    if (displayPrice != 'Free') ...[
                      const SizedBox(width: 4),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 6),
                        child: Text(
                          displayPeriod,
                          style: const TextStyle(
                            fontSize: 13,
                            color: LandingColors.textMuted,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 24),
                if (isPopular)
                  GradientButton(
                    label: ctaLabel,
                    onPressed: onCta,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 24, vertical: 14),
                  )
                else
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: onCta,
                      child: Text(ctaLabel),
                    ),
                  ),
                const SizedBox(height: 24),
                const Divider(color: LandingColors.divider),
                const SizedBox(height: 16),
                ...features.map(
                  (f) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.check_circle_rounded,
                          color: LandingColors.success,
                          size: 18,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            f,
                            style: const TextStyle(
                              fontSize: 14,
                              color: LandingColors.textSecondary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
