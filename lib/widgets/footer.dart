import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../core/theme/landing_colors.dart';
import '../core/constants/landing_constants.dart';

class LandingFooter extends StatelessWidget {
  const LandingFooter({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isDesktop = width >= 900;
    final isTablet = width >= 600 && width < 900;

    return Container(
      color: LandingColors.primary,
      padding: EdgeInsets.symmetric(
        horizontal: isDesktop ? 48 : 24,
        vertical: 64,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Column(
            children: [
              isDesktop
                  ? Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: _columns(context),
                    )
                  : isTablet
                      ? Wrap(
                          spacing: 48,
                          runSpacing: 48,
                          children: _columns(context)
                              .map((c) => SizedBox(width: 240, child: c))
                              .toList(),
                        )
                      : Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: _columns(context)
                              .expand((c) => [c, const SizedBox(height: 40)])
                              .toList(),
                        ),
              const SizedBox(height: 48),
              const Divider(color: Color(0xFF1E293B)),
              const SizedBox(height: 24),
              _BottomBar(),
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> _columns(BuildContext context) => [
        Expanded(child: _BrandColumn()),
        const SizedBox(width: 48),
        Expanded(child: _LinkColumn(title: 'Product', links: const {
          'Features': '/features',
          'Pricing': '/pricing',
          'iOS App': '#',
          'Android App': '#',
        })),
        const SizedBox(width: 32),
        Expanded(child: _LinkColumn(title: 'Company', links: const {
          'About': '/about',
          'Contact': '/contact',
          'Privacy Policy': '#',
          'Terms of Service': '#',
        })),
        const SizedBox(width: 32),
        Expanded(child: _ContactColumn()),
      ];
}

class _BrandColumn extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                gradient: LandingColors.brandGradient,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.bolt_rounded,
                  color: Colors.white, size: 18),
            ),
            const SizedBox(width: 10),
            const Text(
              'TradeSync',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: Colors.white,
                letterSpacing: -0.3,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        const Text(
          LandingConstants.tagline,
          style: TextStyle(
            fontSize: 13,
            color: Color(0xFF94A3B8),
            height: 1.6,
          ),
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            _SocialIcon(icon: Icons.language, url: LandingConstants.twitterLink),
            const SizedBox(width: 12),
            _SocialIcon(icon: Icons.business, url: LandingConstants.linkedinLink),
            const SizedBox(width: 12),
            _SocialIcon(icon: Icons.camera_alt_outlined,
                url: LandingConstants.instagramLink),
          ],
        ),
      ],
    );
  }
}

class _SocialIcon extends StatefulWidget {
  const _SocialIcon({required this.icon, required this.url});
  final IconData icon;
  final String url;

  @override
  State<_SocialIcon> createState() => _SocialIconState();
}

class _SocialIconState extends State<_SocialIcon> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      cursor: SystemMouseCursors.click,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: _hovered
              ? LandingColors.accent.withOpacity(0.2)
              : const Color(0xFF1E293B),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(
          widget.icon,
          color: _hovered ? LandingColors.highlight : const Color(0xFF94A3B8),
          size: 18,
        ),
      ),
    );
  }
}

class _LinkColumn extends StatelessWidget {
  const _LinkColumn({required this.title, required this.links});
  final String title;
  final Map<String, String> links;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: Colors.white,
            letterSpacing: 0.5,
          ),
        ),
        const SizedBox(height: 16),
        ...links.entries.map(
          (e) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: _FooterLink(label: e.key, route: e.value),
          ),
        ),
      ],
    );
  }
}

class _FooterLink extends StatefulWidget {
  const _FooterLink({required this.label, required this.route});
  final String label;
  final String route;

  @override
  State<_FooterLink> createState() => _FooterLinkState();
}

class _FooterLinkState extends State<_FooterLink> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () {
          if (widget.route.startsWith('/')) context.go(widget.route);
        },
        child: Text(
          widget.label,
          style: TextStyle(
            fontSize: 14,
            color: _hovered ? Colors.white : const Color(0xFF94A3B8),
          ),
        ),
      ),
    );
  }
}

class _ContactColumn extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Contact',
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: Colors.white,
            letterSpacing: 0.5,
          ),
        ),
        const SizedBox(height: 16),
        _ContactItem(
          icon: Icons.email_outlined,
          text: LandingConstants.contactEmail,
        ),
        const SizedBox(height: 12),
        _ContactItem(
          icon: Icons.location_on_outlined,
          text: LandingConstants.address,
        ),
        const SizedBox(height: 12),
        _ContactItem(
          icon: Icons.access_time_rounded,
          text: LandingConstants.supportHours,
        ),
      ],
    );
  }
}

class _ContactItem extends StatelessWidget {
  const _ContactItem({required this.icon, required this.text});
  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: const Color(0xFF64748B), size: 16),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 13,
              color: Color(0xFF94A3B8),
              height: 1.5,
            ),
          ),
        ),
      ],
    );
  }
}

class _BottomBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.sizeOf(context).width < 600;
    final year = DateTime.now().year;

    final links = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _FooterLink(label: 'Privacy Policy', route: '#'),
        const SizedBox(width: 24),
        _FooterLink(label: 'Terms of Service', route: '#'),
      ],
    );

    final copy = Text(
      '© $year TradeSync. All rights reserved.',
      style: const TextStyle(fontSize: 13, color: Color(0xFF64748B)),
    );

    if (isMobile) {
      return Column(
        children: [copy, const SizedBox(height: 16), links],
      );
    }

    return Row(
      children: [copy, const Spacer(), links],
    );
  }
}
