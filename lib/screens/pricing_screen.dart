import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import '../core/theme/landing_colors.dart';
import '../widgets/navbar.dart';
import '../widgets/footer.dart';
import '../widgets/section_wrapper.dart';
import '../widgets/pricing_card.dart';

class PricingScreen extends StatefulWidget {
  const PricingScreen({super.key});

  @override
  State<PricingScreen> createState() => _PricingScreenState();
}

class _PricingScreenState extends State<PricingScreen> {
  bool _isAnnual = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const LandingNavbar(),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _PricingHero(
              isAnnual: _isAnnual,
              onToggle: (v) => setState(() => _isAnnual = v),
            ),
            _PricingCards(isAnnual: _isAnnual),
            const _FaqSection(),
            const LandingFooter(),
          ],
        ),
      ),
    );
  }
}

class _PricingHero extends StatelessWidget {
  const _PricingHero({required this.isAnnual, required this.onToggle});
  final bool isAnnual;
  final ValueChanged<bool> onToggle;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 100, horizontal: 24),
      decoration: const BoxDecoration(gradient: LandingColors.heroGradient),
      child: Column(
        children: [
          const Text(
            'Simple, Transparent Pricing',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 48,
              fontWeight: FontWeight.w800,
              color: Colors.white,
              letterSpacing: -1,
            ),
          )
              .animate()
              .fadeIn(duration: 700.ms)
              .slideY(begin: 0.2, curve: Curves.easeOut),
          const SizedBox(height: 16),
          Text(
            'Start free. Grow with us.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 18,
              color: Colors.white.withOpacity(0.8),
            ),
          ).animate().fadeIn(delay: 200.ms, duration: 700.ms),
          const SizedBox(height: 36),
          _BillingToggle(isAnnual: isAnnual, onToggle: onToggle),
        ],
      ),
    );
  }
}

class _BillingToggle extends StatelessWidget {
  const _BillingToggle({required this.isAnnual, required this.onToggle});
  final bool isAnnual;
  final ValueChanged<bool> onToggle;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.12),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _ToggleTab(
            label: 'Monthly',
            selected: !isAnnual,
            onTap: () => onToggle(false),
          ),
          _ToggleTab(
            label: 'Annual',
            selected: isAnnual,
            onTap: () => onToggle(true),
            badge: 'Save 20%',
          ),
        ],
      ),
    );
  }
}

class _ToggleTab extends StatelessWidget {
  const _ToggleTab({
    required this.label,
    required this.selected,
    required this.onTap,
    this.badge,
  });
  final String label;
  final bool selected;
  final VoidCallback onTap;
  final String? badge;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: selected ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(9),
        ),
        child: Row(
          children: [
            Text(
              label,
              style: TextStyle(
                color: selected ? LandingColors.accent : Colors.white,
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
            if (badge != null) ...[
              const SizedBox(width: 6),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: LandingColors.success.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  badge!,
                  style: const TextStyle(
                    color: LandingColors.success,
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _PricingCards extends StatelessWidget {
  const _PricingCards({required this.isAnnual});
  final bool isAnnual;

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.sizeOf(context).width >= 900;

    final cards = [
      PricingCard(
        tier: 'Starter',
        price: 'Free',
        annualPrice: 'Free',
        period: 'forever',
        description: 'Perfect for getting started',
        features: const [
          'Up to 5 customers',
          '10 invoices per month',
          'Basic scheduling',
          'Expense tracking',
          'Basic reports',
          'Email support',
        ],
        ctaLabel: 'Get Started Free',
        isAnnual: isAnnual,
        onCta: () => context.go('/signup'),
      ),
      PricingCard(
        tier: 'Professional',
        price: '\$19',
        annualPrice: '\$15',
        period: '/month',
        description: 'For growing contractors',
        features: const [
          'Unlimited customers',
          'Unlimited invoices',
          'PDF report export',
          'Expense tracking & receipts',
          'Priority email support',
          'Advanced scheduling',
          'Tax calculation (all provinces)',
        ],
        ctaLabel: 'Start Free Trial',
        isPopular: true,
        isAnnual: isAnnual,
        onCta: () => context.go('/signup'),
      ),
      PricingCard(
        tier: 'Business',
        price: '\$49',
        annualPrice: '\$39',
        period: '/month',
        description: 'For established businesses',
        features: const [
          'Everything in Professional',
          'Multi-user (up to 10 seats)',
          'Advanced business reports',
          'API access',
          'Dedicated account manager',
          'Custom invoice branding',
          'Priority phone support',
        ],
        ctaLabel: 'Start Free Trial',
        isAnnual: isAnnual,
        onCta: () => context.go('/signup'),
      ),
    ];

    return SectionWrapper(
      backgroundColor: LandingColors.background,
      child: isDesktop
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: cards
                  .expand((c) => [Expanded(child: c), const SizedBox(width: 24)])
                  .toList()
                ..removeLast(),
            )
          : Column(
              children: cards
                  .expand((c) => [c, const SizedBox(height: 24)])
                  .toList()
                ..removeLast(),
            ),
    );
  }
}

class _FaqSection extends StatelessWidget {
  const _FaqSection();

  @override
  Widget build(BuildContext context) {
    return SectionWrapper(
      backgroundColor: LandingColors.cardWhite,
      child: Column(
        children: [
          const Text(
            'Frequently Asked Questions',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.w800,
              color: LandingColors.textPrimary,
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: 40),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: Column(
              children: const [
                _FaqItem(
                  question: 'Can I cancel my subscription at any time?',
                  answer:
                      'Yes, absolutely. You can cancel your subscription at any time from your account settings. You\'ll retain access until the end of your billing period, with no penalties or extra charges.',
                ),
                _FaqItem(
                  question: 'Is there a free trial?',
                  answer:
                      'Yes! All paid plans come with a 14-day free trial. No credit card is required to start. You\'ll have full access to all Professional features during the trial.',
                ),
                _FaqItem(
                  question: 'Can I switch plans later?',
                  answer:
                      'Absolutely. You can upgrade or downgrade your plan at any time. Upgrades take effect immediately. Downgrades take effect at the next billing cycle.',
                ),
                _FaqItem(
                  question: 'Is my data secure?',
                  answer:
                      'Yes. All data is encrypted in transit and at rest. We use industry-standard security practices and never share your data with third parties.',
                ),
                _FaqItem(
                  question: 'Do you offer discounts for annual billing?',
                  answer:
                      'Yes — switching to annual billing saves you 20% compared to monthly billing. That\'s equivalent to getting over 2 months free every year.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _FaqItem extends StatefulWidget {
  const _FaqItem({required this.question, required this.answer});
  final String question;
  final String answer;

  @override
  State<_FaqItem> createState() => _FaqItemState();
}

class _FaqItemState extends State<_FaqItem> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          onTap: () => setState(() => _expanded = !_expanded),
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    widget.question,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: LandingColors.textPrimary,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                AnimatedRotation(
                  turns: _expanded ? 0.5 : 0,
                  duration: const Duration(milliseconds: 200),
                  child: const Icon(Icons.expand_more_rounded,
                      color: LandingColors.textSecondary),
                ),
              ],
            ),
          ),
        ),
        AnimatedCrossFade(
          firstChild: const SizedBox(width: double.infinity),
          secondChild: Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Text(
              widget.answer,
              style: const TextStyle(
                fontSize: 15,
                color: LandingColors.textSecondary,
                height: 1.6,
              ),
            ),
          ),
          crossFadeState:
              _expanded ? CrossFadeState.showSecond : CrossFadeState.showFirst,
          duration: const Duration(milliseconds: 250),
        ),
        const Divider(color: LandingColors.divider, height: 1),
      ],
    );
  }
}
