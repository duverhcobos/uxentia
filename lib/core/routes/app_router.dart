import 'package:go_router/go_router.dart';
import 'package:uxentia/core/routes/routes_list.dart';

import '../../features/auth/presentation/cubit/auth_cubit.dart';
import 'go_router_refresh_stream.dart';
import 'auth_guard.dart';

/// Configuración central del enrutador de la aplicación.
///
/// SOLID (SRP): Esta clase es tonta ("Dumb Config").
/// Solo define "qué URL pinta qué pantalla" y las transiciones animadas.
/// La compleja lógica de seguridad ha sido cedida permanentemente a `AuthGuard`.
class AppRouter {
  final AuthCubit authCubit;

  AppRouter(this.authCubit);

  late final GoRouter router = GoRouter(
    initialLocation: '/catalog',
    // Le explicamos a GoRouter que re-evalúe el redirect CADA VEZ que el cubit emita
    refreshListenable: GoRouterRefreshStream(authCubit.stream),
    // Delegación limpia de responsabilidad (SRP)
    redirect: (context, state) =>
        AuthGuard.evaluate(context, state, authCubit.state),
    routes: routes,
  );
}
