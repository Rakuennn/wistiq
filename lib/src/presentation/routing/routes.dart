abstract class Routes {
  static const home = RouteConfig('home', 'home');
  static const folder = RouteConfig('folder', 'folder');
  static const profile = RouteConfig('profile', 'profile');
  static const wistiqClass = RouteConfig('wistiq-class', '/wistiq-class/:id');
  static const deck = RouteConfig('deck', '/deck/:deckId');
  static const flashCard = RouteConfig('flash-card', '/flash-card');
  static const studySelection = RouteConfig('study-selection', '/study-selection');
  static const search = RouteConfig('search', 'search');
}

class RouteConfig {
  final String name;
  final String path;

  const RouteConfig(this.name, this.path);
}
