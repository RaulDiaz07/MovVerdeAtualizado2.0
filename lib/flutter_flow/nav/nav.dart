import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';


import '/flutter_flow/flutter_flow_util.dart';

import '/index.dart';

export 'package:go_router/go_router.dart';
export 'serialization_util.dart';

const kTransitionInfoKey = '__transition_info__';

GlobalKey<NavigatorState> appNavigatorKey = GlobalKey<NavigatorState>();

class AppStateNotifier extends ChangeNotifier {
  AppStateNotifier._();

  static AppStateNotifier? _instance;
  static AppStateNotifier get instance => _instance ??= AppStateNotifier._();

  bool showSplashImage = true;

  void stopShowingSplashImage() {
    showSplashImage = false;
    notifyListeners();
  }
}

GoRouter createRouter(AppStateNotifier appStateNotifier) => GoRouter(
      initialLocation: '/',
      debugLogDiagnostics: true,
      refreshListenable: appStateNotifier,
      navigatorKey: appNavigatorKey,
      errorBuilder: (context, state) => InicioWidget(),
      routes: [
        FFRoute(
          name: '_initialize',
          path: '/',
          builder: (context, _) => InicioWidget(),
        ),
        FFRoute(
          name: InicioWidget.routeName,
          path: InicioWidget.routePath,
          builder: (context, params) => InicioWidget(),
        ),
        FFRoute(
          name: MapaWidget.routeName,
          path: MapaWidget.routePath,
          builder: (context, params) => MapaWidget(),
        ),
        FFRoute(
          name: ComunidadeWidget.routeName,
          path: ComunidadeWidget.routePath,
          builder: (context, params) => ComunidadeWidget(
            mapa: params.getParam(
              'mapa',
              ParamType.bool,
            ),
          ),
        ),
        FFRoute(
          name: PapelaoWidget.routeName,
          path: PapelaoWidget.routePath,
          builder: (context, params) => PapelaoWidget(
            mapa: params.getParam(
              'mapa',
              ParamType.bool,
            ),
          ),
        ),
        FFRoute(
          name: ConfiguracoesWidget.routeName,
          path: ConfiguracoesWidget.routePath,
          builder: (context, params) => ConfiguracoesWidget(),
        ),
        FFRoute(
          name: ModoadminWidget.routeName,
          path: ModoadminWidget.routePath,
          builder: (context, params) => ModoadminWidget(),
        ),
        FFRoute(
          name: AddmapWidget.routeName,
          path: AddmapWidget.routePath,
          builder: (context, params) => AddmapWidget(),
        ),
        FFRoute(
          name: SlcLocaisWidget.routeName,
          path: SlcLocaisWidget.routePath,
          builder: (context, params) => SlcLocaisWidget(),
        ),
        FFRoute(
          name: PapelaolixoWidget.routeName,
          path: PapelaolixoWidget.routePath,
          builder: (context, params) => PapelaolixoWidget(
            mapa: params.getParam(
              'mapa',
              ParamType.bool,
            ),
          ),
        ),
        FFRoute(
          name: MetalWidget.routeName,
          path: MetalWidget.routePath,
          builder: (context, params) => MetalWidget(
            mapa: params.getParam(
              'mapa',
              ParamType.bool,
            ),
          ),
        ),
        FFRoute(
          name: MetallixoWidget.routeName,
          path: MetallixoWidget.routePath,
          builder: (context, params) => MetallixoWidget(
            mapa: params.getParam(
              'mapa',
              ParamType.bool,
            ),
          ),
        ),
        FFRoute(
          name: VidroWidget.routeName,
          path: VidroWidget.routePath,
          builder: (context, params) => VidroWidget(
            mapa: params.getParam(
              'mapa',
              ParamType.bool,
            ),
          ),
        ),
        FFRoute(
          name: VidrolixoWidget.routeName,
          path: VidrolixoWidget.routePath,
          builder: (context, params) => VidrolixoWidget(
            mapa: params.getParam(
              'mapa',
              ParamType.bool,
            ),
          ),
        ),
        FFRoute(
          name: EletricoWidget.routeName,
          path: EletricoWidget.routePath,
          builder: (context, params) => EletricoWidget(
            mapa: params.getParam(
              'mapa',
              ParamType.bool,
            ),
          ),
        ),
        FFRoute(
          name: OrganicoWidget.routeName,
          path: OrganicoWidget.routePath,
          builder: (context, params) => OrganicoWidget(
            mapa: params.getParam(
              'mapa',
              ParamType.bool,
            ),
          ),
        ),
        FFRoute(
          name: OrganicolixoWidget.routeName,
          path: OrganicolixoWidget.routePath,
          builder: (context, params) => OrganicolixoWidget(
            mapa: params.getParam(
              'mapa',
              ParamType.bool,
            ),
          ),
        ),
        FFRoute(
          name: PlasticoWidget.routeName,
          path: PlasticoWidget.routePath,
          builder: (context, params) => PlasticoWidget(
            mapa: params.getParam(
              'mapa',
              ParamType.bool,
            ),
          ),
        ),
        FFRoute(
          name: PlasticolixoWidget.routeName,
          path: PlasticolixoWidget.routePath,
          builder: (context, params) => PlasticolixoWidget(
            mapa: params.getParam(
              'mapa',
              ParamType.bool,
            ),
          ),
        ),
        FFRoute(
          name: EletricolixoWidget.routeName,
          path: EletricolixoWidget.routePath,
          builder: (context, params) => EletricolixoWidget(
            mapa: params.getParam(
              'mapa',
              ParamType.bool,
            ),
          ),
        ),
        FFRoute(
          name: LoginCopy2Widget.routeName,
          path: LoginCopy2Widget.routePath,
          builder: (context, params) => LoginCopy2Widget(),
        ),
        FFRoute(
          name: MovverdeWidget.routeName,
          path: MovverdeWidget.routePath,
          builder: (context, params) => MovverdeWidget(),
        ),
        FFRoute(
          name: CentralReciclagemWidget.routeName,
          path: CentralReciclagemWidget.routePath,
          builder: (context, params) => CentralReciclagemWidget(),
        ),
        FFRoute(
          name: AddOngWidget.routeName,
          path: AddOngWidget.routePath,
          builder: (context, params) => AddOngWidget(),
        ),
        FFRoute(
          name: SlcOngWidget.routeName,
          path: SlcOngWidget.routePath,
          builder: (context, params) => SlcOngWidget(),
        ),
        FFRoute(
          name: OngsWidget.routeName,
          path: OngsWidget.routePath,
          builder: (context, params) => OngsWidget(),
        )
      ].map((r) => r.toRoute(appStateNotifier)).toList(),
    );

extension NavParamExtensions on Map<String, String?> {
  Map<String, String> get withoutNulls => Map.fromEntries(
        entries
            .where((e) => e.value != null)
            .map((e) => MapEntry(e.key, e.value!)),
      );
}

extension NavigationExtensions on BuildContext {
  void safePop() {
    // If there is only one route on the stack, navigate to the initial
    // page instead of popping.
    if (canPop()) {
      pop();
    } else {
      go('/');
    }
  }
}

extension _GoRouterStateExtensions on GoRouterState {
  Map<String, dynamic> get extraMap =>
      extra != null ? extra as Map<String, dynamic> : {};
  Map<String, dynamic> get allParams => <String, dynamic>{}
    ..addAll(pathParameters)
    ..addAll(uri.queryParameters)
    ..addAll(extraMap);
  TransitionInfo get transitionInfo => extraMap.containsKey(kTransitionInfoKey)
      ? extraMap[kTransitionInfoKey] as TransitionInfo
      : TransitionInfo.appDefault();
}

class FFParameters {
  FFParameters(this.state, [this.asyncParams = const {}]);

  final GoRouterState state;
  final Map<String, Future<dynamic> Function(String)> asyncParams;

  Map<String, dynamic> futureParamValues = {};

  // Parameters are empty if the params map is empty or if the only parameter
  // present is the special extra parameter reserved for the transition info.
  bool get isEmpty =>
      state.allParams.isEmpty ||
      (state.allParams.length == 1 &&
          state.extraMap.containsKey(kTransitionInfoKey));
  bool isAsyncParam(MapEntry<String, dynamic> param) =>
      asyncParams.containsKey(param.key) && param.value is String;
  bool get hasFutures => state.allParams.entries.any(isAsyncParam);
  Future<bool> completeFutures() => Future.wait(
        state.allParams.entries.where(isAsyncParam).map(
          (param) async {
            final doc = await asyncParams[param.key]!(param.value)
                .onError((_, __) => null);
            if (doc != null) {
              futureParamValues[param.key] = doc;
              return true;
            }
            return false;
          },
        ),
      ).onError((_, __) => [false]).then((v) => v.every((e) => e));

  dynamic getParam<T>(
    String paramName,
    ParamType type, {
    bool isList = false,
  }) {
    if (futureParamValues.containsKey(paramName)) {
      return futureParamValues[paramName];
    }
    if (!state.allParams.containsKey(paramName)) {
      return null;
    }
    final param = state.allParams[paramName];
    // Got parameter from `extras`, so just directly return it.
    if (param is! String) {
      return param;
    }
    // Return serialized value.
    return deserializeParam<T>(
      param,
      type,
      isList,
    );
  }
}

class FFRoute {
  const FFRoute({
    required this.name,
    required this.path,
    required this.builder,
    this.requireAuth = false,
    this.asyncParams = const {},
    this.routes = const [],
  });

  final String name;
  final String path;
  final bool requireAuth;
  final Map<String, Future<dynamic> Function(String)> asyncParams;
  final Widget Function(BuildContext, FFParameters) builder;
  final List<GoRoute> routes;

  GoRoute toRoute(AppStateNotifier appStateNotifier) => GoRoute(
        name: name,
        path: path,
        pageBuilder: (context, state) {
          fixStatusBarOniOS16AndBelow(context);
          final ffParams = FFParameters(state, asyncParams);
          final page = ffParams.hasFutures
              ? FutureBuilder(
                  future: ffParams.completeFutures(),
                  builder: (context, _) => builder(context, ffParams),
                )
              : builder(context, ffParams);
          final child = page;

          final transitionInfo = state.transitionInfo;
          return transitionInfo.hasTransition
              ? CustomTransitionPage(
                  key: state.pageKey,
                  child: child,
                  transitionDuration: transitionInfo.duration,
                  transitionsBuilder:
                      (context, animation, secondaryAnimation, child) =>
                          PageTransition(
                    type: transitionInfo.transitionType,
                    duration: transitionInfo.duration,
                    reverseDuration: transitionInfo.duration,
                    alignment: transitionInfo.alignment,
                    child: child,
                  ).buildTransitions(
                    context,
                    animation,
                    secondaryAnimation,
                    child,
                  ),
                )
              : MaterialPage(key: state.pageKey, child: child);
        },
        routes: routes,
      );
}

class TransitionInfo {
  const TransitionInfo({
    required this.hasTransition,
    this.transitionType = PageTransitionType.fade,
    this.duration = const Duration(milliseconds: 300),
    this.alignment,
  });

  final bool hasTransition;
  final PageTransitionType transitionType;
  final Duration duration;
  final Alignment? alignment;

  static TransitionInfo appDefault() => TransitionInfo(hasTransition: false);
}

class RootPageContext {
  const RootPageContext(this.isRootPage, [this.errorRoute]);
  final bool isRootPage;
  final String? errorRoute;

  static bool isInactiveRootPage(BuildContext context) {
    final rootPageContext = context.read<RootPageContext?>();
    final isRootPage = rootPageContext?.isRootPage ?? false;
    final location = GoRouterState.of(context).uri.toString();
    return isRootPage &&
        location != '/' &&
        location != rootPageContext?.errorRoute;
  }

  static Widget wrap(Widget child, {String? errorRoute}) => Provider.value(
        value: RootPageContext(true, errorRoute),
        child: child,
      );
}

extension GoRouterLocationExtension on GoRouter {
  String getCurrentLocation() {
    final RouteMatch lastMatch = routerDelegate.currentConfiguration.last;
    final RouteMatchList matchList = lastMatch is ImperativeRouteMatch
        ? lastMatch.matches
        : routerDelegate.currentConfiguration;
    return matchList.uri.toString();
  }
}
