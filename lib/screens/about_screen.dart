import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import '../core/theme/landing_colors.dart';
import '../widgets/navbar.dart';
import '../widgets/footer.dart';
import '../widgets/section_wrapper.dart';
import '../widgets/gradient_button.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const LandingNavbar(),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _AboutHero(),
            _MissionSection(),
            _ValuesSection(),
            _TeamSection(),
            _AboutCta(),
            const LandingFooter(),
          ],
        ),
      ),
    );
  }
}

class _AboutHero extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 100, horizontal: 24),
      decoration: const BoxDecoration(gradient: LandingColors.heroGradient),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: Column(
            children: [
              const Text(
                'Built by Contractors,\nfor Contractors',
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
              Text(
                'We understand the challenges of running a trade business because we\'ve lived them. TradeSync was born from frustration with outdated tools and a desire to make contractors\' lives easier.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.white.withOpacity(0.8),
                  height: 1.6,
                ),
              ).animate().fadeIn(delay: 200.ms, duration: 700.ms),
            ],
          ),
        ),
      ),
    );
  }
}

class _MissionSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.sizeOf(context).width >= 900;

    return SectionWrapper(
      backgroundColor: LandingColors.cardWhite,
      child: isDesktop
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: _MissionText()),
                const SizedBox(width: 64),
                Expanded(child: _MissionVisual()),
              ],
            )
          : Column(
              children: [
                _MissionText(),
                const SizedBox(height: 40),
                _MissionVisual(),
              ],
            ),
    );
  }
}

class _MissionText extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          decoration: BoxDecoration(
            color: LandingColors.accent.withOpacity(0.1),
            borderRadius: BorderRadius.circular(100),
          ),
          child: const Text(
            'Our Mission',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: LandingColors.accent,
              letterSpacing: 0.5,
            ),
          ),
        ),
        const SizedBox(height: 20),
        const Text(
          'Empowering every contractor to run a world-class business',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w800,
            color: LandingColors.textPrimary,
            height: 1.2,
            letterSpacing: -0.5,
          ),
        ),
        const SizedBox(height: 20),
        const Text(
          'Contractors are the backbone of our communities — they build our homes, keep our systems running, and power local economies. Yet most of them are forced to run their businesses with outdated spreadsheets, paper invoices, and disconnected apps.',
          style: TextStyle(
            fontSize: 15,
            color: LandingColors.textSecondary,
            height: 1.7,
          ),
        ),
        const SizedBox(height: 16),
        const Text(
          'TradeSync exists to change that. We believe every contractor deserves access to the same powerful business tools that large companies have — simple enough to use on a job site, powerful enough to scale your business.',
          style: TextStyle(
            fontSize: 15,
            color: LandingColors.textSecondary,
            height: 1.7,
          ),
        ),
      ],
    );
  }
}

class _MissionVisual extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        gradient: LandingColors.brandGradient,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        children: [
          const Icon(Icons.handshake_rounded, color: Colors.white, size: 48),
          const SizedBox(height: 20),
          const Text(
            'Our Promise',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 16),
          ...[
            'Built for how contractors actually work',
            'Continuous improvement based on your feedback',
            'Transparent pricing — no hidden fees ever',
            'Your data is always yours',
          ].map(
            (text) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                children: [
                  const Icon(Icons.check_circle_rounded,
                      color: Colors.white, size: 18),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      text,
                      style: const TextStyle(
                          color: Colors.white, fontSize: 14, height: 1.5),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ValuesSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SectionWrapper(
      backgroundColor: LandingColors.surfaceLight,
      child: Column(
        children: [
          const Text(
            'What We Stand For',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.w800,
              color: LandingColors.textPrimary,
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: 48),
          LayoutBuilder(builder: (context, constraints) {
            final isDesktop = constraints.maxWidth >= 700;
            final cardWidth = isDesktop
                ? (constraints.maxWidth - 48) / 3
                : double.infinity;
            return Wrap(
              spacing: 24,
              runSpacing: 24,
              children: [
                SizedBox(
                  width: cardWidth,
                  child: _ValueCard(
                    icon: Icons.auto_awesome_rounded,
                    color: LandingColors.accent,
                    title: 'Simplicity',
                    description:
                        'We obsess over making complex tasks feel effortless. If something takes too many taps, we redesign it until it doesn\'t.',
                  ),
                ),
                SizedBox(
                  width: cardWidth,
                  child: _ValueCard(
                    icon: Icons.shield_rounded,
                    color: LandingColors.highlight,
                    title: 'Reliability',
                    description:
                        'Your business depends on your tools. TradeSync is built to be available, fast, and accurate — every single time you need it.',
                  ),
                ),
                SizedBox(
                  width: cardWidth,
                  child: _ValueCard(
                    icon: Icons.trending_up_rounded,
                    color: LandingColors.success,
                    title: 'Growth',
                    description:
                        'We succeed only when you succeed. Everything we build is designed to help you win more work and grow your business.',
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

class _ValueCard extends StatelessWidget {
  const _ValueCard({
    required this.icon,
    required this.color,
    required this.title,
    required this.description,
  });
  final IconData icon;
  final Color color;
  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: LandingColors.cardWhite,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: LandingColors.divider),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(height: 16),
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
      ),
    );
  }
}

class _TeamSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SectionWrapper(
      backgroundColor: LandingColors.cardWhite,
      child: Column(
        children: [
          const Text(
            'Our Team',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.w800,
              color: LandingColors.textPrimary,
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'A passionate team dedicated to helping contractors thrive.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16, color: LandingColors.textSecondary),
          ),
          const SizedBox(height: 48),
          LayoutBuilder(builder: (context, constraints) {
            final isDesktop = constraints.maxWidth >= 700;
            final cardWidth = isDesktop
                ? (constraints.maxWidth - 48) / 3
                : double.infinity;
            return Wrap(
              spacing: 24,
              runSpacing: 24,
              alignment: WrapAlignment.center,
              children: [
                SizedBox(
                  width: cardWidth,
                  child: _TeamCard(
                    name: 'Alex Chen',
                    role: 'CEO & Co-Founder',
                    initials: 'AC',
                    color: LandingColors.accent,
                    bio: 'Former roofing contractor turned software founder. Built TradeSync after years of struggling with spreadsheets.',
                  ),
                ),
                SizedBox(
                  width: cardWidth,
                  child: _TeamCard(
                    name: 'Maria Santos',
                    role: 'CTO & Co-Founder',
                    initials: 'MS',
                    color: LandingColors.highlight,
                    bio: '10 years of mobile app development. Passionate about building tools that work beautifully on any device.',
                  ),
                ),
                SizedBox(
                  width: cardWidth,
                  child: _TeamCard(
                    name: 'David Park',
                    role: 'Head of Product',
                    initials: 'DP',
                    color: LandingColors.success,
                    bio: 'Product designer with a background in construction management. Translates contractor feedback into great UX.',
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

class _TeamCard extends StatelessWidget {
  const _TeamCard({
    required this.name,
    required this.role,
    required this.initials,
    required this.color,
    required this.bio,
  });
  final String name;
  final String role;
  final String initials;
  final Color color;
  final String bio;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: LandingColors.cardWhite,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: LandingColors.divider),
      ),
      child: Column(
        children: [
          CircleAvatar(
            radius: 40,
            backgroundColor: color.withOpacity(0.15),
            child: Text(
              initials,
              style: TextStyle(
                color: color,
                fontWeight: FontWeight.w800,
                fontSize: 22,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            name,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: LandingColors.textPrimary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            role,
            style: const TextStyle(
              fontSize: 13,
              color: LandingColors.textMuted,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            bio,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 13,
              color: LandingColors.textSecondary,
              height: 1.6,
            ),
          ),
          const SizedBox(height: 16),
          IconButton(
            icon: const Icon(Icons.link_rounded,
                color: LandingColors.accent, size: 20),
            onPressed: () {},
            tooltip: 'LinkedIn',
          ),
        ],
      ),
    );
  }
}

class _AboutCta extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SectionWrapper(
      backgroundColor: LandingColors.surfaceLight,
      child: Container(
        padding: const EdgeInsets.all(48),
        decoration: BoxDecoration(
          gradient: LandingColors.brandGradient,
          borderRadius: BorderRadius.circular(24),
        ),
        child: Column(
          children: [
            const Text(
              'Have a question or idea?',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w800,
                color: Colors.white,
                letterSpacing: -0.5,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'We\'d love to hear from you. Our team responds within 24 hours.',
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontSize: 16, color: Colors.white.withOpacity(0.8)),
            ),
            const SizedBox(height: 28),
            GradientButton(
              label: 'Get in Touch',
              onPressed: () => context.go('/contact'),
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
            ),
          ],
        ),
      ),
    );
  }
}
