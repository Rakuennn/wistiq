import 'package:auto_route/auto_route.dart';
import 'package:wistiq_project/src/presentation/routing/router.gr.dart';
import 'package:wistiq_project/src/presentation/routing/routes.dart';

@AutoRouterConfig(replaceInRouteName: 'Screen|Page,Route')
class AppRouter extends RootStackRouter {
  @override
  RouteType get defaultRouteType => RouteType.material();

  @override
  List<AutoRoute> get routes => [
    AutoRoute(
      page: NavShell.page,
      initial: true,
      children: [
        AutoRoute(page: HomeRoute.page, initial: true, path: Routes.home.path),
        AutoRoute(page: FolderRoute.page, path: Routes.folder.path),
        AutoRoute(page: ProfileRoute.page, path: Routes.profile.path),
      ],
    ),
    AutoRoute(page: WistiqClassRoute.page, path: Routes.wistiqClass.path),
    AutoRoute(
      page: DeckRoute.page,
      path: Routes.deck.path,
      children: [
        AutoRoute(
          page: StudySelectionRoute.page,
          path: Routes.studySelection.path,
          children: [AutoRoute(page: FlashCardRoute.page, path: Routes.flashCard.path)],
        ),
      ],
    ),
  ];
}
