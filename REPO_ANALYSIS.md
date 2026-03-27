# Análisis del Repositorio: Flutter Enterprise SOLID Template

> **Proyecto:** Uxentia  
> **Versión:** 0.1.0  
> **Fecha de análisis:** 27 de marzo de 2026  
> **Flutter SDK:** ^3.8.1 | **Dart SDK:** ^3.8.1

---

## Tabla de Contenidos

1. [Visión General](#1-visión-general)
2. [Arquitectura y Patrones](#2-arquitectura-y-patrones)
3. [Tech Stack](#3-tech-stack)
4. [Estructura de Carpetas](#4-estructura-de-carpetas)
5. [Features Implementadas](#5-features-implementadas)
6. [Gestión de Estado](#6-gestión-de-estado)
7. [Navegación y Routing](#7-navegación-y-routing)
8. [Localización (i18n)](#8-localización-i18n)
9. [Sistema de Tema](#9-sistema-de-tema)
10. [Inyección de Dependencias](#10-inyección-de-dependencias)
11. [Testing](#11-testing)
12. [Manejo de Entornos](#12-manejo-de-entornos)
13. [Patrones y Convenciones Notables](#13-patrones-y-convenciones-notables)
14. [Archivos de Configuración Clave](#14-archivos-de-configuración-clave)

---

## 1. Visión General

**Uxentia** no es simplemente una plantilla: es una implementación de referencia arquitectónica que demuestra cómo construir aplicaciones Flutter de nivel productivo siguiendo estándares rigurosos de ingeniería de software a nivel Senior/Enterprise.

| Atributo | Valor |
|---|---|
| **Nombre** | Uxentia |
| **Propósito** | Template y caso de estudio empresarial de Flutter con Clean Architecture + SOLID |
| **Plataformas** | iOS, Android, Web |
| **Material Design** | Material Design 3 |
| **Null Safety** | Habilitado (full null safety) |
| **Code Generation** | Habilitado (`generate: true`) |

---

## 2. Arquitectura y Patrones

### 2.1 Enfoque Principal: Clean Architecture + SOLID

La aplicación sigue estrictamente la **Clean Architecture de Robert C. Martin** combinada con los **Principios SOLID**:

#### S — Single Responsibility Principle (SRP)
- Cada clase, widget y Cubit tiene exactamente una razón para cambiar.
- Las vistas son "Dumb Views" (UI puramente reactiva, sin lógica).
- Toda la lógica de negocio se delega a Blocs/Cubits.

#### O — Open/Closed Principle (OCP)
- `Environment` e `INetworkService` están abiertos para extensión pero cerrados para modificación.
- Se puede cambiar de Dio a HTTP sin modificar código de aplicación.

#### L — Liskov Substitution Principle (LSP)
- Interfaces como `IAuthRepository` garantizan intercambiabilidad de implementaciones.
- La lógica de aplicación no se rompe independientemente de la implementación usada.

#### I — Interface Segregation Principle (ISP)
- Interfaces mínimas y precisas.
- `INetworkService` está separado de `IAuthRepository`.
- Ninguna clase depende de métodos que no usa.

#### D — Dependency Inversion Principle (DIP)
- Todo se inyecta vía interfaces a través de un contenedor DI central (`GetIt`).
- La capa Domain nunca depende de la capa Data.
- Domain define contratos; Data los satisface.

### 2.2 Modelo de Capas

```
┌─────────────────────────────────────────────────┐
│        PRESENTATION LAYER (UI)                  │
│  - Screens (StatelessWidgets / "Dumb Views")    │
│  - Cubits/Blocs (State Management)              │
│  - Widgets (Composable UI Components)           │
└─────────────────────────────────────────────────┘
                         ↓ usa
┌─────────────────────────────────────────────────┐
│        DOMAIN LAYER (Business Logic)            │
│  - Entities (Pure Dart, Immutable)              │
│  - Use Cases (una responsabilidad c/u)          │
│  - Repositories (Interfaces/Contratos)          │
│  - Value Objects (Email, Password + validación) │
│  - Failures (manejo de errores)                 │
└─────────────────────────────────────────────────┘
                         ↓ implementa
┌─────────────────────────────────────────────────┐
│        DATA LAYER (Infrastructure)              │
│  - Repositories Implementation                  │
│  - Data Sources (Remote / Local)                │
│  - Models (Serialización, extienden Entities)   │
│  - Exceptions (mapeadas a Failures)             │
└─────────────────────────────────────────────────┘
                         ↓ consume
┌─────────────────────────────────────────────────┐
│        EXTERNAL SERVICES                        │
│  - HTTP Clients (Dio, HTTP)                     │
│  - Local Storage (FlutterSecureStorage)         │
│  - Third-party APIs                             │
└─────────────────────────────────────────────────┘
```

### 2.3 Manejo Funcional de Errores

- Usa **`Either<Failure, Success>`** del paquete `dartz`.
- No se lanzan excepciones en la lógica de negocio.
- Todos los errores se mapean a tipos `Failure` del dominio.
- La UI reacciona a estados, no a excepciones.

---

## 3. Tech Stack

### 3.1 Dependencias Principales

| Propósito | Paquete | Versión |
|---|---|---|
| State Management | `flutter_bloc` | ^9.1.1 |
| Dependency Injection | `get_it` | ^9.2.1 |
| Routing & Navigation | `go_router` | ^17.0.0 |
| HTTP Client | `dio` | ^5.9.2 |
| HTTP (Alternativo) | `http` | ^1.6.0 |
| Secure Storage | `flutter_secure_storage` | ^10.0.0 |
| Validación de Formularios | `formz` | ^0.8.0 |
| Objetos Inmutables | `equatable` | ^2.0.8 |
| Programación Funcional | `dartz` | ^0.10.1 |
| Localización | `intl` | ^0.20.2 |
| Conectividad | `internet_connection_checker` | ^3.0.1 |
| Preferencias Locales | `shared_preferences` | ^2.5.3 |
| Code Generation | `injectable` | ^2.7.1+4 |

### 3.2 Dependencias de Desarrollo

| Propósito | Paquete | Versión |
|---|---|---|
| Unit Testing | `flutter_test` | (SDK) |
| Bloc Testing | `bloc_test` | ^10.0.0 |
| Mocking | `mocktail` | ^1.0.4 |
| Linting | `flutter_lints` | ^5.0.0 |

---

## 4. Estructura de Carpetas

```
lib/
├── main.dart                              # Entry point sin lógica
├── core/                                  # Infraestructura compartida
│   ├── bootstrap/
│   │   └── app_bootstrap.dart             # Orquestador de inicialización
│   ├── constants/
│   │   └── environment/
│   │       └── environment.dart           # Configuración dinámica por entorno
│   ├── di/
│   │   └── setup_di.dart                  # Service Locator (GetIt)
│   ├── errors/                            # Manejo global de errores
│   ├── localization/
│   │   └── cubit/
│   │       └── locale_cubit.dart          # Estado global de idioma
│   ├── logging/
│   │   ├── interfaces/
│   │   │   └── i_logger_service.dart
│   │   └── implementations/
│   │       ├── debug_logger_service_impl.dart
│   │       └── crashlytics_logger_service_impl.dart
│   ├── network/
│   │   ├── api/
│   │   │   └── auth_api_service.dart      # Configuración Dio
│   │   ├── interfaces/
│   │   │   ├── i_network_service.dart     # Abstracción cliente HTTP
│   │   │   └── i_network_info.dart        # Verificador de conexión
│   │   ├── implementations/
│   │   │   ├── dio_network_service_impl.dart
│   │   │   └── network_info_impl.dart
│   │   └── interceptors/
│   │       ├── auth_interceptor.dart
│   │       └── refresh_token_interceptor.dart
│   ├── routes/
│   │   ├── app_router.dart                # Configuración GoRouter
│   │   ├── auth_guard.dart                # Lógica de protección de rutas
│   │   ├── routes_list.dart               # Todas las rutas declaradas
│   │   ├── custom_transitions.dart        # Transiciones de animación
│   │   └── go_router_refresh_stream.dart
│   ├── theme/
│   │   ├── app_theme.dart                 # ThemeData Material 3
│   │   └── app_colors.dart                # Paleta de colores centralizada
│   └── ui/                                # Componentes UI reutilizables
│       ├── inputs/                        # Buttons, TextFields, Checkboxes
│       ├── layout/                        # Cards, Grids, Modals
│       ├── feedback/                      # Alerts, Loaders, Snackbars
│       └── widgets/
│           └── uxentia_grid_card.dart
│
├── features/                              # Módulos de negocio independientes
│   ├── auth/                              # Feature de autenticación
│   │   ├── data/
│   │   │   ├── datasources/
│   │   │   │   ├── interfaces/
│   │   │   │   └── implementations/
│   │   │   ├── models/
│   │   │   ├── repositories/
│   │   │   └── exceptions/
│   │   ├── domain/
│   │   │   ├── entities/
│   │   │   ├── failures/
│   │   │   ├── repositories/
│   │   │   ├── use_cases/
│   │   │   └── value_objects/
│   │   └── presentation/
│   │       ├── cubit/
│   │       ├── screens/
│   │       └── widgets/
│   ├── home/
│   ├── catalog/
│   ├── basic_inputs/
│   ├── compound_components/
│   ├── data_visualization/
│   ├── feedback_interaction/
│   ├── full_ui_patterns/
│   ├── layout_containers/
│   └── navigation/
│
└── l10n/                                  # Archivos de localización
    ├── app_es.arb                         # Español (idioma por defecto)
    ├── app_en.arb                         # Inglés
    ├── app_pt.arb                         # Portugués
    └── app_localizations.dart             # Clase auto-generada
```

---

## 5. Features Implementadas

Cada feature sigue la estructura **Feature-First** con capas independientes `data/`, `domain/` y `presentation/`.

| Feature | Descripción |
|---|---|
| **auth** | Login email/contraseña, login con Google, recupero de contraseña, verificación de sesión, logout, almacenamiento seguro de tokens |
| **home** | Área autenticada protegida con información de usuario y logout |
| **catalog** | Hub de navegación con cuadrícula de categorías, tarjetas interactivas y datos mock |
| **basic_inputs** | Showcase de componentes UI: text inputs, buttons, selects, formularios |
| **compound_components** | Widgets avanzados compuestos |
| **data_visualization** | Gráficas y visualización de datos |
| **feedback_interaction** | Alerts, toasts, snackbars, diálogos, indicadores de carga |
| **full_ui_patterns** | Patrones de pantalla completa y layouts complejos |
| **layout_containers** | Cards, grids, scrollviews, layouts responsivos |
| **navigation** | Implementaciones de menú y ejemplos de navegación |

### Casos de Uso de Auth

| Use Case | Descripción |
|---|---|
| `LoginUseCase` | Autenticación con email y contraseña |
| `LoginWithGoogleUseCase` | Autenticación con Google OAuth |
| `CheckAuthStatusUseCase` | Verificación de sesión activa |
| `LogoutUseCase` | Cierre de sesión y limpieza de tokens |
| `ForgotPasswordUseCase` | Flujo de recuperación de contraseña |

---

## 6. Gestión de Estado

### 6.1 Tecnología: flutter_bloc (Patrón BLoC con Cubits)

### 6.2 Estrategia de Dos Niveles

**Nivel 1: Estado Global (LazySingleton)**

| Cubit | Alcance | Propósito |
|---|---|---|
| `AuthCubit` | App completa | Estado de autenticación global |
| `LocaleCubit` | App completa | Preferencia de idioma global |

Registrados como **LazySingleton**: instancia única compartida por toda la app, route guards y UI reaccionan consistentemente.

**Nivel 2: Estado Local de Pantalla (Factory)**

| Cubit | Alcance | Propósito |
|---|---|---|
| `LoginCubit` | Solo LoginScreen | Estado reactivo del formulario de login |
| `ForgotPasswordCubit` | Solo ForgotPasswordScreen | Estado del flujo de recuperación |

Instancia nueva en cada navegación, destruida al salir de la pantalla.

### 6.3 Patrón de Estado Inmutable

```dart
class LoginState extends Equatable {
  final Email email;
  final Password password;
  final FormzSubmissionStatus status;
  final bool isValid;
  final String? errorMessage;

  const LoginState({...});

  LoginState copyWith({...}); // Transiciones inmutables
}
```

### 6.4 Flujo de Emisión de Estados

```
Interacción del Usuario
        ↓
Método del Cubit llamado
        ↓
Lógica de Negocio (Use Case)
        ↓
Estado emitido via emit()
        ↓
BlocBuilder / BlocListener reaccionan
        ↓
UI redibujada
```

### 6.5 Value Objects con Formz

Validación reactiva de formularios sin `GlobalKey`:

```dart
class Email extends FormzInput<String, EmailValidationError> {
  static final _emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+');

  const Email.pure() : super.pure('');
  const Email.dirty([super.value = '']) : super.dirty();

  @override
  EmailValidationError? validator(String value) {
    if (value.isEmpty) return EmailValidationError.empty;
    if (!_emailRegex.hasMatch(value)) return EmailValidationError.invalid;
    return null;
  }
}
```

---

## 7. Navegación y Routing

### 7.1 Tecnología: GoRouter (^17.0.0)

Routing declarativo y type-safe con soporte para:
- Rutas con nombre y parámetros
- Deep linking
- Navegación anidada
- Redirects automáticos con guards

### 7.2 Arquitectura del Router

```dart
class AppRouter {
  final AuthCubit authCubit;

  late final GoRouter router = GoRouter(
    initialLocation: '/catalog',
    refreshListenable: GoRouterRefreshStream(authCubit.stream),
    redirect: (context, state) =>
        AuthGuard.evaluate(context, state, authCubit.state),
    routes: routes,
  );
}
```

### 7.3 Auth Guard (SRP + OCP)

```dart
class AuthGuard {
  static const List<String> publicRoutes = ['/login', '/forgot-password'];

  static String? evaluate(BuildContext context, GoRouterState state, AuthState authState) {
    // Retorna path de redirección o null (permitir)
    // Open/Closed: agregar rutas públicas solo requiere modificar la lista
  }
}
```

### 7.4 Rutas Disponibles

| Ruta | Pantalla | Protección | Transición |
|---|---|---|---|
| `/splash` | SplashScreen | Pública | Fade |
| `/login` | LoginScreen | Pública | Slide Up |
| `/forgot-password` | ForgotPasswordScreen | Pública | Fade |
| `/home` | HomeScreen | **Protegida** | Fade (700ms) |
| `/catalog` | CatalogScreen | Pública | Fade |
| `/basic-inputs` | BasicInputsScreen | Pública | Fade |

---

## 8. Localización (i18n)

### 8.1 Stack Tecnológico

- `flutter_localizations` (Flutter SDK)
- `intl` (^0.20.2)
- Formato **ARB** (Application Resource Bundle)

### 8.2 Idiomas Soportados

| Código | Idioma | Archivo |
|---|---|---|
| `es` | Español (por defecto) | `app_es.arb` |
| `en` | Inglés | `app_en.arb` |
| `pt` | Portugués | `app_pt.arb` |

### 8.3 Workflow de Uso

1. Agregar clave a todos los `.arb`:
```json
// app_es.arb
{ "logoutButton": "Cerrar Sesión" }
// app_en.arb
{ "logoutButton": "Logout" }
// app_pt.arb
{ "logoutButton": "Sair" }
```

2. Generar código:
```bash
flutter gen-l10n
```

3. Usar en widgets:
```dart
final l10n = AppLocalizations.of(context)!;
Text(l10n.logoutButton)
```

### 8.4 Cambio de Idioma en Runtime

```dart
context.read<LocaleCubit>().changeLocale(const Locale('en'));  // Idioma específico
context.read<LocaleCubit>().toggleLanguage();                  // Cicla: es → en → pt → es
context.read<LocaleCubit>().clearLocale();                     // Usa idioma del sistema
```

### 8.5 Configuración

**Archivo:** `l10n.yaml`
```yaml
arb-dir: lib/l10n
template-arb-file: app_es.arb
output-localization-file: app_localizations.dart
```

---

## 9. Sistema de Tema

### 9.1 Material Design 3

La app usa **Material 3** con sistema de tema dual:

**Tema Claro:**
```dart
colorScheme: const ColorScheme.light(
  primary: AppColors.primaryLight,   // #6200EE (Morado)
  surface: AppColors.surfaceLight,   // Blanco
  error: AppColors.errorLight,       // #B00020 (Rojo)
)
```

**Tema Oscuro:**
```dart
colorScheme: const ColorScheme.dark(
  primary: AppColors.primaryDark,    // #BB86FC (Morado claro)
  surface: AppColors.surfaceDark,    // Gris oscuro
  error: AppColors.errorDark,        // #CF6679 (Rosa)
)
```

### 9.2 Paleta de Colores (`AppColors`)

| Token | Light | Dark | Uso |
|---|---|---|---|
| `primaryLight/Dark` | #6200EE | #BB86FC | Color principal/brand |
| `backgroundLight/Dark` | #F5F5F5 | #121212 | Fondo de página |
| `surfaceLight/Dark` | #FFFFFF | #1E1E1E | Superficies de cards/inputs |
| `textLight/Dark` | #1F1F1F | #E0E0E0 | Color de texto |
| `errorLight/Dark` | #B00020 | #CF6679 | Estado de error/validación |

### 9.3 Cambio Automático

```dart
themeMode: ThemeMode.system, // Sigue preferencia del dispositivo
```

> **Ventaja SRP:** Ningún widget tiene colores hardcodeados. Cambiar el diseño requiere modificar solo `app_theme.dart` y `app_colors.dart`.

---

## 10. Inyección de Dependencias

### 10.1 Tecnología: GetIt Service Locator (^9.2.1)

### 10.2 Orden de Registro

```dart
final locator = GetIt.instance;

void setupDI() {
  // 1. Clientes HTTP
  locator.registerLazySingleton<Dio>(() { ... });
  locator.registerLazySingleton<http.Client>(() => http.Client());

  // 2. Logger (detecta producción automáticamente)
  const bool isProduction = bool.fromEnvironment('dart.vm.product');
  locator.registerLazySingleton<ILoggerService>(
    () => isProduction ? CrashlyticsLoggerServiceImpl() : DebugLoggerServiceImpl(),
  );

  // 3. Servicios Core
  locator.registerLazySingleton<FlutterSecureStorage>(...);
  locator.registerLazySingleton<INetworkService>(...);

  // 4. Data Sources y Repositorios
  locator.registerLazySingleton<IRemoteAuthDataSource>(...);
  locator.registerLazySingleton<ILocalAuthDataSource>(...);
  locator.registerLazySingleton<IAuthRepository>(...);

  // 5. Use Cases
  locator.registerLazySingleton(() => LoginUseCase(locator<IAuthRepository>()));
  // ... otros use cases

  // 6. Cubits Globales (LazySingleton)
  locator.registerLazySingleton<AuthCubit>(...);
  locator.registerLazySingleton<LocaleCubit>(() => LocaleCubit());

  // 7. Cubits de Pantalla (Factory - nueva instancia c/vez)
  locator.registerFactory(() => LoginCubit(locator<LoginUseCase>()));
  locator.registerFactory(() => ForgotPasswordCubit(...));

  // 8. Router
  locator.registerLazySingleton<AppRouter>(() => AppRouter(locator<AuthCubit>()));
}
```

### 10.3 Ciclo de Vida

| Tipo | Instancias | Usado para |
|---|---|---|
| `LazySingleton` | 1 (compartida) | AuthCubit, Use Cases, Network, Router, Logger |
| `Factory` | Nueva por llamada | LoginCubit, ForgotPasswordCubit |

### 10.4 Flujo DIP

```
UI → Cubit → Use Case → IRepository (Interface)
                               ↓
                     Data Layer Implementation
                     (Remote, Local, Cache)
```

---

## 11. Testing

### 11.1 Stack de Testing

| Herramienta | Versión | Propósito |
|---|---|---|
| `flutter_test` | SDK | Unit y widget testing |
| `bloc_test` | ^10.0.0 | Testing de BLoC/Cubit con estados |
| `mocktail` | ^1.0.4 | Mocking de dependencias |

### 11.2 Estructura de Tests

```
test/
└── features/               # Espejo de lib/features/
    └── [feature_name]/
        ├── domain/
        ├── data/
        └── presentation/
```

### 11.3 Patrones de Testing

**Unit Test de Use Case:**
```dart
test('LoginUseCase debería llamar al repositorio y retornar usuario', () async {
  final mockRepo = MockIAuthRepository();
  when(() => mockRepo.loginWithEmailPassword(...))
      .thenAnswer((_) async => Right(mockUser));

  final result = await LoginUseCase(mockRepo)(email: 'a@b.com', password: '123');

  expect(result, Right(mockUser));
  verify(() => mockRepo.loginWithEmailPassword(...)).called(1);
});
```

**Bloc Test:**
```dart
blocTest<LoginCubit, LoginState>(
  'emite [LoginLoading, LoginSuccess] cuando login es exitoso',
  build: () {
    when(() => loginUseCase(...)).thenAnswer((_) async => Right(mockUser));
    return LoginCubit(loginUseCase);
  },
  act: (cubit) => cubit.login('a@b.com', 'password123'),
  expect: () => [LoginLoading(), LoginSuccess(mockUser)],
);
```

### 11.4 Beneficios del Diseño Testeable

- Lógica de dominio testeable sin UI ni HTTP.
- Todas las dependencias son interfaces mockeables.
- Tests determinísticos y reproducibles.

---

## 12. Manejo de Entornos

### 12.1 Multi-Entorno via Dart Defines

| Entorno | Variable | URL Base |
|---|---|---|
| `dev` | `ENV=dev` | `https://dummyjson.com` |
| `stg` | `ENV=stg` | `https://stg.tu-empresa.com/v1` |
| `prod` | `ENV=prod` | `https://api.tu-empresa.com/v1` |

### 12.2 Comandos de Ejecución

```bash
# Desarrollo
flutter run --dart-define=ENV=dev --dart-define=API_TOKEN=dev_token

# Staging
flutter run --dart-define=ENV=stg --dart-define=API_TOKEN=stg_token

# Producción
flutter build appbundle --dart-define=ENV=prod --dart-define=API_TOKEN=prod_token
```

### 12.3 Perfiles en VS Code (`.vscode/launch.json`)

| Perfil | Entorno |
|---|---|
| 🚀 Solid DEV | Desarrollo |
| 🛠️ Solid STG | Staging |
| 🔥 Solid PROD | Producción |

### 12.4 Seguridad de Configuración

- Sin secretos hardcodeados en el código fuente.
- Valores inyectados en tiempo de compilación, compilados a binario AOT.
- Resistente a ingeniería inversa (a diferencia de archivos `.env`).

---

## 13. Patrones y Convenciones Notables

### 13.1 Error Handling Funcional con Either

```dart
// Domain retorna Either<Failure, Success>
Future<Either<AuthFailure, User>> loginWithEmailPassword({...});

// Uso sin excepciones
result.fold(
  (failure) => emit(AuthError(failure.message)),  // Left (error)
  (user)    => emit(AuthSuccess(user)),            // Right (éxito)
);
```

### 13.2 Resiliencia de Red

```dart
Future<Either<AuthFailure, User>> login(...) async {
  // 1. Verificar conectividad ANTES de llamar a la API
  if (!await networkInfo.isConnected) return const Left(NetworkFailure());

  try {
    final user = await remoteDataSource.login(...);
    await localDataSource.saveUserSession(user); // Persistir en éxito
    return Right(user);
  } on UnauthorizedException {
    return Left(InvalidCredentialsFailure());
  } on RestApiException catch (e) {
    return Left(ServerFailure(e.message));
  }
}
```

### 13.3 Validación Reactiva de Formularios (Sin GlobalKey)

```dart
// En el Cubit
void emailChanged(String value) {
  final email = Email.dirty(value);
  emit(state.copyWith(
    email: email,
    isValid: Formz.validate([email, state.password]),
  ));
}

// En la UI (puramente reactiva)
BlocBuilder<LoginCubit, LoginState>(
  buildWhen: (prev, curr) => prev.email != curr.email,
  builder: (context, state) => CustomTextField(
    onChanged: (v) => context.read<LoginCubit>().emailChanged(v),
    errorText: state.email.displayError != null ? 'Email inválido' : null,
  ),
);
```

### 13.4 Abstracción del Logger

```dart
abstract class ILoggerService {
  void debug(String message);
  void info(String message);
  void warning(String message, {Object? error, StackTrace? stackTrace});
  void error(String message, {required Object error, required StackTrace stackTrace});
  void crash(String message, Object error, StackTrace stackTrace);
}

// Implementación cambia automáticamente según entorno
locator.registerLazySingleton<ILoggerService>(
  () => isProduction ? CrashlyticsLoggerServiceImpl() : DebugLoggerServiceImpl(),
);
```

### 13.5 Bootstrap Pattern

```dart
class AppBootstrap {
  static Future<void> init() async {
    WidgetsFlutterBinding.ensureInitialized();
    setupDI();

    FlutterError.onError = (details) {
      logger.crash('Flutter Error', details.exception, details.stack!);
    };

    PlatformDispatcher.instance.onError = (error, stack) {
      logger.crash('Async Error', error, stack);
      return true;
    };
  }
}
```

### 13.6 Interceptores de Red

- **`AuthInterceptor`:** Inyecta token JWT en cada request.
- **`RefreshTokenInterceptor`:** Maneja renovación automática de tokens en respuestas 401.

---

## 14. Archivos de Configuración Clave

| Archivo | Propósito |
|---|---|
| [pubspec.yaml](pubspec.yaml) | Manifiesto de dependencias y configuración Flutter |
| [l10n.yaml](l10n.yaml) | Configuración del generador de localización |
| [analysis_options.yaml](analysis_options.yaml) | Reglas de lint (`flutter_lints`) |
| [lib/core/di/setup_di.dart](lib/core/di/setup_di.dart) | Registro de todas las dependencias |
| [lib/core/routes/app_router.dart](lib/core/routes/app_router.dart) | Configuración central del router |
| [lib/core/theme/app_theme.dart](lib/core/theme/app_theme.dart) | ThemeData Light/Dark |
| [lib/core/theme/app_colors.dart](lib/core/theme/app_colors.dart) | Paleta de colores centralizada |
| [lib/core/constants/environment/environment.dart](lib/core/constants/environment/environment.dart) | Gestión de entornos (DEV/STG/PROD) |
| [lib/main.dart](lib/main.dart) | Entry point de la aplicación |

---

*Análisis generado automáticamente el 27 de marzo de 2026.*
