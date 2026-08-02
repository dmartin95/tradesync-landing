abstract final class LandingConstants {
  static const String appName = 'TradeSync';
  static const String tagline = 'Run your contracting business from your phone';
  static const String description =
      'TradeSync puts invoicing, scheduling, customers, and expenses in one '
      'powerful app built for contractors.';

  static const String contactEmail = 'hello@tradesync.app';
  static const String address = 'Canada & United States';
  static const String responseTime = '< 24 hours';
  static const String supportHours = 'Mon–Fri, 9am–6pm EST';

  // App store links (placeholders)
  static const String appStoreLink = 'https://apps.apple.com';
  static const String googlePlayLink = 'https://play.google.com';

  // Social links (placeholders)
  static const String twitterLink = 'https://twitter.com/tradesync';
  static const String linkedinLink = 'https://linkedin.com/company/tradesync';
  static const String instagramLink = 'https://instagram.com/tradesync';

  // API (placeholder)
  static const String apiBaseUrl =
      'https://tradesync-api-production-30e9.up.railway.app';

  // Nav items
  static const List<Map<String, String>> navItems = [
    {'label': 'Home', 'route': '/'},
    {'label': 'Features', 'route': '/features'},
    {'label': 'Pricing', 'route': '/pricing'},
    {'label': 'About', 'route': '/about'},
    {'label': 'Contact', 'route': '/contact'},
  ];

  // Stats
  static const List<Map<String, dynamic>> stats = [
    {'value': 5000, 'suffix': '+', 'label': 'Users'},
    {'value': 50000, 'suffix': '+', 'label': 'Invoices Sent'},
    {'value': 2, 'suffix': 'M+', 'label': 'Dollars Collected', 'prefix': '\$'},
    {'value': 4.9, 'suffix': '★', 'label': 'App Rating', 'isDouble': true},
  ];
}
