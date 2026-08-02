import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../core/theme/landing_colors.dart';
import '../core/constants/landing_constants.dart';
import 'gradient_button.dart';

class LandingNavbar extends StatefulWidget implements PreferredSizeWidget {
  const LandingNavbar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(64);

  @override
  State<LandingNavbar> createState() => _LandingNavbarState();
}

class _LandingNavbarState extends State<LandingNavbar> {
  bool _scrolled = false;
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    // Listen to primary scroll position
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _setupScrollListener();
    });
  }

  void _setupScrollListener() {
    final scrollable = Scrollable.maybeOf(context);
    if (scrollable != null) {
      scrollable.position.addListener(_onScroll);
    }
  }

  void _onScroll() {
    final scrollable = Scrollable.maybeOf(context);
    if (scrollable == null) return;
    final offset = scrollable.position.pixels;
    final wasScrolled = _scrolled;
    _scrolled = offset > 20;
    if (wasScrolled != _scrolled) setState(() {});
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final location = GoRouterState.of(context).uri.path;
    final isMobile = MediaQuery.sizeOf(context).width < 768;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      decoration: BoxDecoration(
        color: _scrolled ? Colors.white : Colors.transparent,
        boxShadow: _scrolled
            ? [
                BoxShadow(
                  color: Colors.black.withOpacity(0.06),
                  blurRadius: 16,
                  offset: const Offset(0, 2),
                )
              ]
            : [],
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Row(
            children: [
              _Logo(scrolled: _scrolled),
              const Spacer(),
              if (!isMobile) ...[
                _NavLinks(location: location, scrolled: _scrolled),
                const SizedBox(width: 24),
                _AuthButtons(),
              ] else
                _MobileMenuButton(scrolled: _scrolled),
            ],
          ),
        ),
      ),
    );
  }
}

class _Logo extends StatelessWidget {
  const _Logo({required this.scrolled});
  final bool scrolled;

  @override
  Widget build(BuildContext context) {
    final textColor = scrolled ? LandingColors.textPrimary : Colors.white;
    return GestureDetector(
      onTap: () => context.go('/'),
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: Row(
          children: [
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                gradient: LandingColors.brandGradient,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.bolt_rounded,
                  color: Colors.white, size: 20),
            ),
            const SizedBox(width: 10),
            Text(
              'TradeSync',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: textColor,
                letterSpacing: -0.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _NavLinks extends StatelessWidget {
  const _NavLinks({required this.location, required this.scrolled});
  final String location;
  final bool scrolled;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: LandingConstants.navItems.map((item) {
        final isActive = item['route'] == location ||
            (item['route'] != '/' &&
                location.startsWith(item['route']!));
        final color = scrolled ? LandingColors.textPrimary : Colors.white;
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: _NavLink(
            label: item['label']!,
            route: item['route']!,
            isActive: isActive,
            color: color,
          ),
        );
      }).toList(),
    );
  }
}

class _NavLink extends StatefulWidget {
  const _NavLink({
    required this.label,
    required this.route,
    required this.isActive,
    required this.color,
  });

  final String label;
  final String route;
  final bool isActive;
  final Color color;

  @override
  State<_NavLink> createState() => _NavLinkState();
}

class _NavLinkState extends State<_NavLink> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () => context.go(widget.route),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                widget.label,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: widget.isActive
                      ? FontWeight.w700
                      : FontWeight.w500,
                  color: (_hovered || widget.isActive)
                      ? widget.color
                      : widget.color.withOpacity(0.75),
                ),
              ),
              const SizedBox(height: 2),
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                height: 2,
                width: widget.isActive ? 20 : 0,
                decoration: BoxDecoration(
                  color: LandingColors.highlight,
                  borderRadius: BorderRadius.circular(1),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AuthButtons extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        TextButton(
          onPressed: () => context.go('/login'),
          child: const Text(
            'Log In',
            style: TextStyle(
              color: LandingColors.textPrimary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        const SizedBox(width: 8),
        GradientButton(
          label: 'Get Started',
          onPressed: () => context.go('/signup'),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          fontSize: 14,
        ),
      ],
    );
  }
}

class _MobileMenuButton extends StatelessWidget {
  const _MobileMenuButton({required this.scrolled});
  final bool scrolled;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Icon(
        Icons.menu_rounded,
        color: scrolled ? LandingColors.textPrimary : Colors.white,
      ),
      onPressed: () => _openDrawer(context),
    );
  }

  void _openDrawer(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const _MobileDrawer(),
    );
  }
}

class _MobileDrawer extends StatelessWidget {
  const _MobileDrawer();

  @override
  Widget build(BuildContext context) {
    final location = GoRouterState.of(context).uri.path;
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      padding: const EdgeInsets.fromLTRB(24, 12, 24, 40),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: LandingColors.divider,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 20),
          ...LandingConstants.navItems.map((item) {
            final isActive = item['route'] == location;
            return ListTile(
              title: Text(
                item['label']!,
                style: TextStyle(
                  fontWeight:
                      isActive ? FontWeight.w700 : FontWeight.w500,
                  color: isActive
                      ? LandingColors.accent
                      : LandingColors.textPrimary,
                ),
              ),
              trailing: isActive
                  ? const Icon(Icons.chevron_right_rounded,
                      color: LandingColors.accent)
                  : null,
              onTap: () {
                Navigator.pop(context);
                context.go(item['route']!);
              },
            );
          }),
          const Divider(color: LandingColors.divider),
          const SizedBox(height: 8),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () {
                Navigator.pop(context);
                context.go('/login');
              },
              child: const Text('Log In'),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: GradientButton(
              label: 'Get Started',
              onPressed: () {
                Navigator.pop(context);
                context.go('/signup');
              },
            ),
          ),
        ],
      ),
    );
  }
}
