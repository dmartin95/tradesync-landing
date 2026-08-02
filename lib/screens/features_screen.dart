import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../core/theme/landing_colors.dart';
import '../widgets/navbar.dart';
import '../widgets/footer.dart';
import '../widgets/section_wrapper.dart';

class FeaturesScreen extends StatelessWidget {
  const FeaturesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const LandingNavbar(),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _FeaturesHero(),
            ..._features.asMap().entries.map(
              (e) => _FeatureSection(
                feature: e.value,
                reversed: e.key.isOdd,
                light: e.key.isEven,
              ),
            ),
            const LandingFooter(),
          ],
        ),
      ),
    );
  }
}

const List<_FeatureData> _features = [
  _FeatureData(
    icon: Icons.receipt_long_rounded,
    title: 'Smart Invoicing',
    description:
        'Create professional invoices in seconds — not minutes. TradeSync handles tax calculations for every province and state, generates beautiful PDF invoices, and delivers them directly to your customers by email.',
    bullets: [
      'Province & state tax calculation (GST, HST, PST)',
      'One-tap PDF generation and email delivery',
      'Real-time payment status tracking',
    ],
    color: LandingColors.accent,
  ),
  _FeatureData(
    icon: Icons.calendar_month_rounded,
    title: 'Appointment Scheduling',
    description:
        'Take full control of your schedule with an interactive calendar designed for contractors. Link every appointment to a customer, set recurring jobs, and track completion status at a glance.',
    bullets: [
      'Interactive drag-and-drop calendar view',
      'Link appointments directly to customers & invoices',
      'Status tracking: Scheduled, In Progress, Completed',
    ],
    color: LandingColors.highlight,
  ),
  _FeatureData(
    icon: Icons.people_rounded,
    title: 'Customer Management',
    description:
        'Your customers are the heart of your business. TradeSync gives you a full CRM with every contact\'s job history, invoices, notes, and communication log — all searchable in an instant.',
    bullets: [
      'Full contact history with invoice and job records',
      'Powerful search and filter across all customers',
      'Notes, tags, and custom fields per customer',
    ],
    color: Color(0xFF8B5CF6),
  ),
  _FeatureData(
    icon: Icons.receipt_rounded,
    title: 'Expense Tracking',
    description:
        'Stop losing receipts. Snap a photo from your phone and TradeSync captures the expense instantly. Every cost is categorized, date-stamped, and ready for tax time.',
    bullets: [
      'Mobile receipt capture with photo upload',
      'Automatic categorization by expense type',
      'OCR receipt scanning — coming soon',
    ],
    color: LandingColors.success,
  ),
  _FeatureData(
    icon: Icons.bar_chart_rounded,
    title: 'Business Reports',
    description:
        'Know exactly how your business is performing. TradeSync generates revenue, expense, and tax summary reports with one click — and exports them as clean PDFs for your accountant.',
    bullets: [
      'Monthly and annual revenue summaries',
      'Expense breakdown by category',
      'One-click PDF export for accountants',
    ],
    color: Color(0xFFF59E0B),
  ),
  _FeatureData(
    icon: Icons.devices_rounded,
    title: 'Multi-Platform',
    description:
        'Use TradeSync wherever you work — in the field on your phone, at the desk on your computer, or anywhere in between. All your data syncs instantly across every device.',
    bullets: [
      'iOS and Android mobile apps',
      'Full-featured web browser access',
      'Windows desktop app',
    ],
    color: LandingColors.primary,
  ),
];

class _FeaturesHero extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 100, horizontal: 24),
      decoration: const BoxDecoration(gradient: LandingColors.heroGradient),
      child: Column(
        children: [
          const Text(
            'Powerful Features for\nModern Contractors',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 48,
              fontWeight: FontWeight.w800,
              color: Colors.white,
              height: 1.15,
              letterSpacing: -1,
            ),
          )
              .animate()
              .fadeIn(duration: 700.ms)
              .slideY(begin: 0.2, curve: Curves.easeOut),
          const SizedBox(height: 20),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: Text(
              'Every tool you need to run a modern contracting business — built into one intuitive platform.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                color: Colors.white.withOpacity(0.8),
                height: 1.6,
              ),
            ),
          ).animate().fadeIn(delay: 200.ms, duration: 700.ms),
        ],
      ),
    );
  }
}

class _FeatureSection extends StatelessWidget {
  const _FeatureSection({
    required this.feature,
    required this.reversed,
    required this.light,
  });

  final _FeatureData feature;
  final bool reversed;
  final bool light;

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.sizeOf(context).width >= 900;

    final iconSide = Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: feature.color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: feature.color.withOpacity(0.15)),
      ),
      child: Column(
        children: [
          Icon(feature.icon, color: feature.color, size: 64),
          const SizedBox(height: 24),
          ...feature.bullets.map(
            (b) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                children: [
                  Icon(Icons.check_circle_rounded,
                      color: feature.color, size: 18),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      b,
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
    );

    final textSide = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: feature.color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Icon(feature.icon, color: feature.color, size: 32),
        ),
        const SizedBox(height: 20),
        Text(
          feature.title,
          style: const TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.w800,
            color: LandingColors.textPrimary,
            letterSpacing: -0.5,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          feature.description,
          style: const TextStyle(
            fontSize: 16,
            color: LandingColors.textSecondary,
            height: 1.7,
          ),
        ),
      ],
    );

    final children = reversed && isDesktop
        ? [Expanded(child: iconSide), const SizedBox(width: 64), Expanded(child: textSide)]
        : [Expanded(child: textSide), const SizedBox(width: 64), Expanded(child: iconSide)];

    return SectionWrapper(
      backgroundColor:
          light ? LandingColors.cardWhite : LandingColors.surfaceLight,
      child: isDesktop
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: children,
            )
          : Column(
              children: [textSide, const SizedBox(height: 40), iconSide],
            ),
    );
  }
}

class _FeatureData {
  const _FeatureData({
    required this.icon,
    required this.title,
    required this.description,
    required this.bullets,
    required this.color,
  });

  final IconData icon;
  final String title;
  final String description;
  final List<String> bullets;
  final Color color;
}
