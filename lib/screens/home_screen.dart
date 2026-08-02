import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import '../core/theme/landing_colors.dart';
import '../core/constants/landing_constants.dart';
import '../widgets/navbar.dart';
import '../widgets/footer.dart';
import '../widgets/section_wrapper.dart';
import '../widgets/gradient_button.dart';
import '../widgets/feature_card.dart';
import '../widgets/testimonial_card.dart';
import '../widgets/stat_counter.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: const LandingNavbar(),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _HeroSection(),
            _SocialProofSection(),
            _FeaturePreviewSection(),
            _HowItWorksSection(),
            _TestimonialsSection(),
            _CtaBannerSection(),
            const LandingFooter(),
          ],
        ),
      ),
    );
  }
}

// ─── Hero ────────────────────────────────────────────────────────────────────

class _HeroSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final isDesktop = size.width >= 900;

    return Container(
      width: double.infinity,
      constraints: BoxConstraints(minHeight: size.height),
      decoration: const BoxDecoration(gradient: LandingColors.heroGradient),
      child: Column(
        children: [
          Expanded(
            child: Center(
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: isDesktop ? 48 : 24,
                  vertical: 100,
                ),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1200),
                  child: isDesktop
                      ? Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Expanded(flex: 5, child: _HeroContent()),
                            const SizedBox(width: 60),
                            Expanded(flex: 4, child: _PhoneMockup()),
                          ],
                        )
                      : Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            _HeroContent(),
                            const SizedBox(height: 48),
                            SizedBox(
                              height: 380,
                              child: _PhoneMockup(),
                            ),
                          ],
                        ),
                ),
              ),
            ),
          ),
          _ScrollIndicator(),
        ],
      ),
    );
  }
}

class _HeroContent extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final titleSize = width >= 1100 ? 56.0 : width >= 768 ? 44.0 : 36.0;

    return Column(
      crossAxisAlignment: width >= 900
          ? CrossAxisAlignment.start
          : CrossAxisAlignment.center,
      children: [
        // Badge
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.12),
            borderRadius: BorderRadius.circular(100),
            border: Border.all(color: Colors.white.withOpacity(0.25)),
          ),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('🚀', style: TextStyle(fontSize: 14)),
              SizedBox(width: 6),
              Text(
                'Now available on iOS & Android',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        )
            .animate()
            .fadeIn(duration: 600.ms)
            .slideY(begin: -0.2, curve: Curves.easeOut),
        const SizedBox(height: 28),

        // H1
        Text(
          'Run Your Business.\nNot Your Paperwork.',
          textAlign: width >= 900 ? TextAlign.left : TextAlign.center,
          style: TextStyle(
            fontSize: titleSize,
            fontWeight: FontWeight.w800,
            color: Colors.white,
            height: 1.1,
            letterSpacing: -1.5,
          ),
        )
            .animate()
            .fadeIn(delay: 150.ms, duration: 700.ms)
            .slideY(begin: 0.2, curve: Curves.easeOut),
        const SizedBox(height: 20),

        // Subtitle
        Text(
          LandingConstants.description,
          textAlign: width >= 900 ? TextAlign.left : TextAlign.center,
          style: TextStyle(
            fontSize: 18,
            color: Colors.white.withOpacity(0.8),
            height: 1.6,
          ),
        )
            .animate()
            .fadeIn(delay: 300.ms, duration: 700.ms)
            .slideY(begin: 0.2, curve: Curves.easeOut),
        const SizedBox(height: 36),

        // CTA Buttons
        Wrap(
          spacing: 16,
          runSpacing: 12,
          alignment: width >= 900 ? WrapAlignment.start : WrapAlignment.center,
          children: [
            Builder(builder: (context) {
              return GradientButton(
                label: 'Start Free Trial →',
                onPressed: () => context.go('/signup'),
              );
            }),
            OutlinedButton.icon(
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.white,
                side: const BorderSide(color: Colors.white, width: 1.5),
                padding: const EdgeInsets.symmetric(
                    horizontal: 28, vertical: 16),
              ),
              icon: const Icon(Icons.play_circle_outline_rounded,
                  color: Colors.white),
              label: const Text(
                'Watch Demo',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 15,
                ),
              ),
              onPressed: () {},
            ),
          ],
        )
            .animate()
            .fadeIn(delay: 450.ms, duration: 700.ms)
            .slideY(begin: 0.2, curve: Curves.easeOut),
        const SizedBox(height: 20),

        // Social proof line
        Text(
          'No credit card required · Free 14-day trial · Cancel anytime',
          textAlign: width >= 900 ? TextAlign.left : TextAlign.center,
          style: TextStyle(
            fontSize: 12,
            color: Colors.white.withOpacity(0.55),
            fontWeight: FontWeight.w500,
          ),
        ).animate().fadeIn(delay: 600.ms, duration: 600.ms),
      ],
    );
  }
}

class _PhoneMockup extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 280,
        height: 560,
        decoration: BoxDecoration(
          color: const Color(0xFF1E293B),
          borderRadius: BorderRadius.circular(40),
          border: Border.all(color: Colors.white.withOpacity(0.15), width: 2),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 48,
              offset: const Offset(0, 24),
            ),
          ],
        ),
        child: Column(
          children: [
            // Notch
            const SizedBox(height: 16),
            Container(
              width: 80,
              height: 6,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.15),
                borderRadius: BorderRadius.circular(3),
              ),
            ),
            const SizedBox(height: 16),

            // App content
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  children: [
                    // Header
                    Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Good morning,',
                              style: TextStyle(
                                  color: Colors.white60, fontSize: 11),
                            ),
                            const Text(
                              'Alex Johnson',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                        const Spacer(),
                        CircleAvatar(
                          radius: 18,
                          backgroundColor:
                              LandingColors.accent.withOpacity(0.3),
                          child: const Icon(Icons.person_rounded,
                              color: Colors.white, size: 18),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // Revenue card
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        gradient: LandingColors.brandGradient,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Monthly Revenue',
                            style: TextStyle(
                                color: Colors.white70, fontSize: 11),
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            '\$12,480',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 26,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              const Icon(Icons.trending_up_rounded,
                                  color: Colors.greenAccent, size: 14),
                              const SizedBox(width: 4),
                              const Text(
                                '+18% from last month',
                                style: TextStyle(
                                    color: Colors.greenAccent, fontSize: 10),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Stats row
                    Row(
                      children: [
                        Expanded(
                          child: _MiniStatCard(
                            label: 'Invoices',
                            value: '24',
                            icon: Icons.receipt_long_rounded,
                            color: LandingColors.highlight,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: _MiniStatCard(
                            label: 'Customers',
                            value: '47',
                            icon: Icons.people_rounded,
                            color: LandingColors.success,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),

                    // Recent items
                    const Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Recent Invoices',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: 12,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    ...[
                      ('Smith Roofing', '\$1,200', 'Paid'),
                      ('Green HVAC', '\$850', 'Pending'),
                      ('Delta Electric', '\$3,400', 'Paid'),
                    ].map(
                      (item) => Padding(
                        padding: const EdgeInsets.only(bottom: 6),
                        child: _InvoiceRow(
                            name: item.$1,
                            amount: item.$2,
                            status: item.$3),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 8),

            // Bottom nav bar
            Container(
              height: 48,
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.08),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _NavIcon(icon: Icons.home_rounded, active: true),
                  _NavIcon(icon: Icons.receipt_long_rounded),
                  _NavIcon(icon: Icons.calendar_month_rounded),
                  _NavIcon(icon: Icons.people_rounded),
                ],
              ),
            ),
          ],
        ),
      )
          .animate()
          .fadeIn(delay: 500.ms, duration: 800.ms)
          .slideX(begin: 0.15, curve: Curves.easeOut),
    );
  }
}

class _MiniStatCard extends StatelessWidget {
  const _MiniStatCard({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });
  final String label;
  final String value;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 18),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                  fontSize: 16,
                ),
              ),
              Text(
                label,
                style: const TextStyle(color: Colors.white54, fontSize: 10),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _InvoiceRow extends StatelessWidget {
  const _InvoiceRow({
    required this.name,
    required this.amount,
    required this.status,
  });
  final String name;
  final String amount;
  final String status;

  @override
  Widget build(BuildContext context) {
    final isPaid = status == 'Paid';
    return Row(
      children: [
        Expanded(
          child: Text(
            name,
            style: const TextStyle(color: Colors.white70, fontSize: 11),
          ),
        ),
        Text(
          amount,
          style: const TextStyle(
              color: Colors.white, fontWeight: FontWeight.w600, fontSize: 11),
        ),
        const SizedBox(width: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
          decoration: BoxDecoration(
            color: isPaid
                ? LandingColors.success.withOpacity(0.15)
                : Colors.orange.withOpacity(0.15),
            borderRadius: BorderRadius.circular(4),
          ),
          child: Text(
            status,
            style: TextStyle(
              color: isPaid ? LandingColors.success : Colors.orange,
              fontSize: 9,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}

class _NavIcon extends StatelessWidget {
  const _NavIcon({required this.icon, this.active = false});
  final IconData icon;
  final bool active;

  @override
  Widget build(BuildContext context) {
    return Icon(
      icon,
      color: active ? LandingColors.highlight : Colors.white38,
      size: 20,
    );
  }
}

class _ScrollIndicator extends StatefulWidget {
  @override
  State<_ScrollIndicator> createState() => _ScrollIndicatorState();
}

class _ScrollIndicatorState extends State<_ScrollIndicator>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: AnimatedBuilder(
        animation: _controller,
        builder: (_, __) => Transform.translate(
          offset: Offset(0, _controller.value * 6),
          child: Icon(
            Icons.keyboard_arrow_down_rounded,
            color: Colors.white.withOpacity(0.5),
            size: 32,
          ),
        ),
      ),
    );
  }
}

// ─── Social Proof ─────────────────────────────────────────────────────────────

class _SocialProofSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.sizeOf(context).width >= 768;
    return SectionWrapper(
      backgroundColor: LandingColors.cardWhite,
      child: Column(
        children: [
          Text(
            'Trusted by contractors across North America',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontSize: 20,
                  color: LandingColors.textSecondary,
                  fontWeight: FontWeight.w500,
                ),
          ),
          const SizedBox(height: 48),
          isDesktop
              ? Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: _statWidgets(),
                )
              : Wrap(
                  spacing: 32,
                  runSpacing: 32,
                  alignment: WrapAlignment.center,
                  children:
                      _statWidgets().map((w) => SizedBox(width: 140, child: w)).toList(),
                ),
        ],
      ),
    );
  }

  List<Widget> _statWidgets() => [
        const StatCounter(value: 5000, label: 'Users', suffix: '+'),
        const StatCounter(value: 50000, label: 'Invoices Sent', suffix: '+'),
        const StatCounter(
            value: 2, label: 'Dollars Collected', prefix: '\$', suffix: 'M+'),
        const StatCounter(
            value: 4.9, label: 'App Rating', suffix: '★', isDouble: true),
      ];
}

// ─── Feature Preview ──────────────────────────────────────────────────────────

class _FeaturePreviewSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SectionWrapper(
      backgroundColor: LandingColors.surfaceLight,
      child: Column(
        children: [
          _SectionHeader(
            tag: 'Features',
            title: 'Everything You Need to\nRun Your Business',
            subtitle:
                'From quoting to invoicing to customer management — TradeSync covers every part of your workflow.',
          ),
          const SizedBox(height: 48),
          LayoutBuilder(builder: (context, constraints) {
            final crossCount = constraints.maxWidth >= 800 ? 3 : 1;
            return Wrap(
              spacing: 24,
              runSpacing: 24,
              children: [
                SizedBox(
                  width: crossCount == 1
                      ? double.infinity
                      : (constraints.maxWidth - 48) / 3,
                  child: const FeatureCard(
                    icon: Icons.receipt_long_rounded,
                    title: 'Smart Invoicing',
                    description:
                        'Create professional invoices in seconds. Send by email, track payment status, and get paid faster.',
                    iconColor: LandingColors.accent,
                  ),
                ),
                SizedBox(
                  width: crossCount == 1
                      ? double.infinity
                      : (constraints.maxWidth - 48) / 3,
                  child: const FeatureCard(
                    icon: Icons.calendar_month_rounded,
                    title: 'Appointment Scheduling',
                    description:
                        'Interactive calendar with customer linking and status tracking. Never miss a job again.',
                    iconColor: LandingColors.highlight,
                  ),
                ),
                SizedBox(
                  width: crossCount == 1
                      ? double.infinity
                      : (constraints.maxWidth - 48) / 3,
                  child: const FeatureCard(
                    icon: Icons.account_balance_wallet_rounded,
                    title: 'Expense Tracking',
                    description:
                        'Capture receipts with your phone. Keep all expenses organized, categorized, and tax-ready.',
                    iconColor: LandingColors.success,
                  ),
                ),
              ],
            );
          }),
        ],
      ),
    );
  }
}

// ─── How It Works ─────────────────────────────────────────────────────────────

class _HowItWorksSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.sizeOf(context).width >= 768;
    return SectionWrapper(
      backgroundColor: LandingColors.cardWhite,
      child: Column(
        children: [
          _SectionHeader(
            tag: 'Get Started',
            title: 'Up and Running in Minutes',
            subtitle:
                'No complicated setup. Start managing your business the same day.',
          ),
          const SizedBox(height: 56),
          isDesktop
              ? Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: _Step(number: '1', title: 'Create your profile', description: 'Sign up and tell us about your business. Takes less than 2 minutes.')),
                    const SizedBox(width: 32),
                    Expanded(child: _Step(number: '2', title: 'Add your customers', description: 'Import existing contacts or add them manually. Unlimited customers on all plans.')),
                    const SizedBox(width: 32),
                    Expanded(child: _Step(number: '3', title: 'Send your first invoice', description: 'Create a professional invoice and send it directly from your phone or browser.')),
                  ],
                )
              : Column(
                  children: [
                    _Step(number: '1', title: 'Create your profile', description: 'Sign up and tell us about your business. Takes less than 2 minutes.'),
                    const SizedBox(height: 32),
                    _Step(number: '2', title: 'Add your customers', description: 'Import existing contacts or add them manually. Unlimited customers on all plans.'),
                    const SizedBox(height: 32),
                    _Step(number: '3', title: 'Send your first invoice', description: 'Create a professional invoice and send it directly from your phone or browser.'),
                  ],
                ),
        ],
      ),
    );
  }
}

class _Step extends StatelessWidget {
  const _Step({
    required this.number,
    required this.title,
    required this.description,
  });
  final String number;
  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 52,
          height: 52,
          decoration: BoxDecoration(
            gradient: LandingColors.brandGradient,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Center(
            child: Text(
              number,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w800,
                fontSize: 22,
              ),
            ),
          ),
        ),
        const SizedBox(height: 20),
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: LandingColors.textPrimary,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          description,
          style: const TextStyle(
            fontSize: 14,
            color: LandingColors.textSecondary,
            height: 1.6,
          ),
        ),
      ],
    );
  }
}

// ─── Testimonials ─────────────────────────────────────────────────────────────

class _TestimonialsSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFF0F9FF), Color(0xFFEFF6FF)],
        ),
      ),
      child: SectionWrapper(
        backgroundColor: Colors.transparent,
        child: Column(
          children: [
            _SectionHeader(
              tag: 'Testimonials',
              title: 'What Contractors Are Saying',
              subtitle:
                  'Join thousands of contractors who have simplified their business with TradeSync.',
            ),
            const SizedBox(height: 48),
            LayoutBuilder(builder: (context, constraints) {
              final crossCount = constraints.maxWidth >= 800 ? 3 : 1;
              final cardWidth = crossCount == 1
                  ? double.infinity
                  : (constraints.maxWidth - 48) / 3;
              return Wrap(
                spacing: 24,
                runSpacing: 24,
                children: [
                  SizedBox(
                    width: cardWidth,
                    child: const TestimonialCard(
                      name: 'John M.',
                      role: 'Roofing Contractor, Ontario',
                      quote:
                          'TradeSync completely changed how I run my business. I used to spend hours on invoicing every week — now it takes minutes. My customers love getting professional-looking invoices too.',
                      avatarColor: LandingColors.accent,
                    ),
                  ),
                  SizedBox(
                    width: cardWidth,
                    child: const TestimonialCard(
                      name: 'Sarah K.',
                      role: 'HVAC Technician, Alberta',
                      quote:
                          'The scheduling feature alone is worth it. I can see all my jobs for the week, link them to customers, and get reminders. I have not double-booked a client in 8 months.',
                      avatarColor: LandingColors.highlight,
                    ),
                  ),
                  SizedBox(
                    width: cardWidth,
                    child: const TestimonialCard(
                      name: 'Mike T.',
                      role: 'General Contractor, BC',
                      quote:
                          'The expense tracking is a game changer at tax time. I snap a photo of every receipt, categorize it in seconds, and hand my accountant a clean report. No more digging through boxes.',
                      avatarColor: LandingColors.success,
                    ),
                  ),
                ],
              );
            }),
          ],
        ),
      ),
    );
  }
}

// ─── CTA Banner ───────────────────────────────────────────────────────────────

class _CtaBannerSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(gradient: LandingColors.heroGradient),
      padding: const EdgeInsets.symmetric(vertical: 80, horizontal: 24),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 700),
          child: Column(
            children: [
              const Text(
                'Ready to take control of your business?',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                  letterSpacing: -0.5,
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Join over 5,000 contractors already using TradeSync.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.white.withOpacity(0.75),
                ),
              ),
              const SizedBox(height: 36),
              GradientButton(
                label: 'Start Free Trial',
                onPressed: () => context.go('/signup'),
                padding:
                    const EdgeInsets.symmetric(horizontal: 40, vertical: 18),
                fontSize: 17,
              ),
              const SizedBox(height: 16),
              Text(
                '14-day free trial · No credit card required',
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.white.withOpacity(0.55),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── Shared ───────────────────────────────────────────────────────────────────

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
    required this.title,
    required this.subtitle,
    required this.tag,
  });
  final String title;
  final String subtitle;
  final String tag;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          decoration: BoxDecoration(
            color: LandingColors.accent.withOpacity(0.1),
            borderRadius: BorderRadius.circular(100),
          ),
          child: Text(
            tag,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: LandingColors.accent,
              letterSpacing: 0.5,
            ),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          title,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 36,
            fontWeight: FontWeight.w800,
            color: LandingColors.textPrimary,
            letterSpacing: -0.5,
            height: 1.2,
          ),
        ),
        const SizedBox(height: 16),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: Text(
            subtitle,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 16,
              color: LandingColors.textSecondary,
              height: 1.6,
            ),
          ),
        ),
      ],
    );
  }
}
