enum AppSection { dashboard, orders, inventory, partners, reports }

extension AppSectionLabel on AppSection {
  String get label {
    switch (this) {
      case AppSection.dashboard:
        return 'Dashboard';
      case AppSection.orders:
        return 'Orders';
      case AppSection.inventory:
        return 'Inventory';
      case AppSection.partners:
        return 'Partners';
      case AppSection.reports:
        return 'Reports';
    }
  }
}
