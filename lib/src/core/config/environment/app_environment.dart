enum AppEnvironment {
  dev(
    name: 'DEV',
    apiBaseUrl: 'https://dev.api.aster.app',
    enableDebugBanner: true,
  ),
  qa(
    name: 'QA',
    apiBaseUrl: 'https://qa.api.aster.app',
    enableDebugBanner: true,
  ),
  prod(
    name: 'PROD',
    apiBaseUrl: 'https://api.aster.app',
    enableDebugBanner: false,
  );

  const AppEnvironment({
    required this.name,
    required this.apiBaseUrl,
    required this.enableDebugBanner,
  });

  final String name;
  final String apiBaseUrl;
  final bool enableDebugBanner;

  static AppEnvironment fromString(String value) {
    switch (value.toLowerCase()) {
      case 'qa':
        return AppEnvironment.qa;
      case 'prod':
      case 'production':
        return AppEnvironment.prod;
      case 'dev':
      case 'development':
      default:
        return AppEnvironment.dev;
    }
  }
}
