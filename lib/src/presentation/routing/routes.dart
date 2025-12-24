abstract class Routes {
  static const home = RouteConfig('home', '/');
  static const folder = RouteConfig('folder', '/folder');
  static const profile = RouteConfig('profile', '/profile');
  static const wistiqClass = RouteConfig('wistiq-class', '/wistiq-class/:id');
}

class RouteConfig {
  final String name;
  final String path;

  const RouteConfig(this.name, this.path);
}
