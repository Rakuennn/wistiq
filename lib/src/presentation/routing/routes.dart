abstract class Routes {
  static const home = RouteConfig('home', '/'); //top level route
  static const folder = RouteConfig('folder', '/folder'); //top level route
  static const profile = RouteConfig('profile', '/profile'); //top level route
  static const wistiqClass = RouteConfig('wistiq-class', '/wistiq-class/:id');
}

class RouteConfig {
  final String name;
  final String path;

  const RouteConfig(this.name, this.path);
}
