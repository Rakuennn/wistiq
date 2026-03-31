import 'package:auto_route/auto_route.dart';
import 'package:wistiq_project/src/routing/router.gr.dart';
import 'package:wistiq_project/src/routing/routes.dart';

@AutoRouterConfig(replaceInRouteName: 'Screen|Page,Route')
class AppRouter extends RootStackRouter {
  @override
  RouteType get defaultRouteType => RouteType.material();

  @override
  List<AutoRoute> get routes => [
    AutoRoute(
      page: NavBar.page,
      initial: true,
      children: [
        AutoRoute(page: HomeRoute.page, initial: true, path: Routes.home.path),
        AutoRoute(page: FolderRoute.page, path: Routes.folder.path),
        AutoRoute(page: ProfileRoute.page, path: Routes.profile.path),
      ],
    ),
    AutoRoute(page: CollectionRoute.page, path: Routes.collection.path),
    AutoRoute(page: CollectionAddedDecksRoute.page, path: Routes.collectionAddedDecks.path),
    AutoRoute(page: DeckRoute.page, path: Routes.deck.path),
  ];
}