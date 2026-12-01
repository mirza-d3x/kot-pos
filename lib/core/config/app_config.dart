enum Flavor { dev, staging, prod }

class AppConfig {
  const AppConfig({
    required this.flavor,
    required this.baseUrl,
    required this.clientDb,
    required this.logNetwork,
  });

  factory AppConfig.fromFlavor(String? name) {
    final flavor = Flavor.values.asNameMap()[name] ?? Flavor.dev;
    return AppConfig(
      flavor: flavor,
      baseUrl: 'http://103.209.220.154:8028/api/v1',
      clientDb: 'app_db',
      logNetwork: flavor == Flavor.dev,
    );
  }

  final Flavor flavor;
  final String baseUrl;
  final String clientDb;
  final bool logNetwork;
}
