# Guía de Arquitectura y Estructura de Carpetas - Uxentia

Para mantener un código escalable, mantenible y rigurosamente alineado con los **Principios SOLID** y la **Arquitectura Limpia (Clean Architecture)**, la aplicación debe ser un ente vivo y desacoplado, dividiéndose en módulos independientes (features) y un núcleo compartido (core).

## Respuesta a tu duda inicial
> *"necesito una vista donde se van a listar unas tarjetas que son las categorias... no se si es un feature o no"*

**Sí, absolutamente es un feature independiente.**  
Dentro de *Clean Architecture*, cualquier pantalla principal, dashboard o flujo orquestador que posea una lógica para cargar y mostrar un modelo propio, califica perfectamente como un *feature*. A esta vista puedes nombrarla `home`, `catalog` o `dashboard`. 

Siendo estricto al principio de **Single Responsibility Principle**, su única responsabilidad será la de solicitar la metadata de todas las categorías viables, dibujar las tarjetas de acceso y orquestar el enrutamiento de la aplicación, liberando a otras secciones de saber cómo acceder al menú global.

---

## 📂 Árbol de Carpetas Base (Estructura Clean)

```text
lib/
│
├── core/                           # ⚙️ NÚCLEO: Todo lo transversal a la app (Reutilizable 100%)
│   ├── constants/                  # Constantes base (Environments, regex, dimensiones maestras)
│   ├── errors/                     # Excepciones, Failures globales y manejadores
│   ├── network/                    # Configuración e intercepción de red (Dio/HTTP)
│   ├── routes/                     # Router global de la app (GoRouter o AutoRoute)
│   ├── theme/                      # Tema, paletas de colores, tipografías y espaciados
│   ├── utils/                      # Helpers y formatters estáticos generales
│   └── ui/                         # 🧱 COMPONENTES GENÉRICOS (El Catálogo UXENTIA_COMPONENTS.md)
│       ├── inputs/                 # UxButton, UxTextField, UxCheckbox
│       ├── layout/                 # UxCard, UxAccordion, UxModal
│       └── feedback/               # UxAlert, UxSnackbar, UxLoader
│
├── features/                       # 🚀 FUNCIONALIDADES: Módulos independientes que resuelven una meta
│   │
│   ├── catalog/                    # 📌 Tu feature para la Vista principal o "Tarjetas de Categorías"
│   │   ├── data/                   # 👉 Capa de Datos (Modelos, Repositorios Impl, Data Sources)
│   │   │   ├── datasources/        # Contacto directo API o BDD local (Ej: FetchData remoto)
│   │   │   ├── models/             # Modelos serializables con métodos JSON mapper (extends Entity)
│   │   │   └── repositories_impl/  # Implementaciones reales satisfaciendo los contratos del Dominio
│   │   │
│   │   ├── domain/                 # 👉 Capa de Dominio (Capa Pura: cero dependencias ajenas, pura Lógica Módular)
│   │   │   ├── entities/           # Entidades de negocio en su estado inmutable (CategoryEntity)
│   │   │   ├── repositories/       # Interfaces abstractas/Contratos (ICatalogRepository)
│   │   │   └── use_cases/          # Casos de uso (Ej: GetCategoriesOverviewUseCase)
│   │   │
│   │   └── presentation/           # 👉 Capa de Presentación (UI + Framework + Manejo de Estado)
│   │       ├── cubit/              # State Management para este Feature (Bloc / Cubit / Provider)
│   │       ├── screens/            # Pantalla principal (CatalogScreen)
│   │       └── widgets/            # Widgets localizados SÓLO para este feature (OverviewCardWidget)
│   │
│   ├── inputs_and_forms/           # ✅ Feature de Categoría #1
│   │   ├── data/
│   │   ├── domain/
│   │   └── presentation/
│   │
│   ├── navigation_components/      # ✅ Feature de Categoría #2
│   │   ├── data/
│   │   ├── domain/
│   │   └── presentation/
│   │
│   └── data_visualization/         # ✅ Feature de Categoría N...
│       ├── data/
│       ├── domain/
│       └── presentation/
│
├── injection_container.dart        # 💉 Registro de Dependencias (GetIt/Injectable / DIP SOLID)
└── main.dart                       # 🎬 Raíz y punto de entrada Flutter
```

---

## 🧠 ¿Cómo esta estructura abraza y obliga los Principios SOLID?

Aplicar *Clean Architecture* es la manera pragmática de inducir un ecosistema que automáticamente adopta y prefiere **SOLID** de diseño:

1. **S - Single Responsibility Principle (SRP):**  
   Al separar por capas *(Data, Domain, Presentation)*, no cruzas responsabilidades. Tu archivo `GetCategoriesUseCase` no dibuja UI ni formatea el API JSON, tan solo solicita la lógica de negocio; tu `RemoteDataSource` expone sus recursos URL e importa pero no dictamina un manejo de estados de vista.

2. **O - Open/Closed Principle (OCP):**  
   Si en Uxentia luego decides añadir soporte para una nueva Categoría (como "E-commerce Patrón"), sencillamente añadirás una nueva carpeta dentro del bloque `features/`. No vas a interferir, modificar ni propulsar posibles *bugs* de compilación dentro del archivo de la categoría que controla las `Tarjetas Modales` o el `Dashboard`. El proyecto está **abierto** a extensión por features paralelos, y **cerrado** a modificaciones masivas inestables.

3. **L - Liskov Substitution Principle (LSP):**  
   Tú declaras interfaces teóricas puras en tu dominio (`ICatalogRepository`). El dominio consumirá la información venga de donde venga. Ya luego puedes pasarle una inyección del servidor web o crear temporalmente un código de burla local mock en caché *SQLite*, garantizando que operarán exactamente igual sin reventar la vista.

4. **I - Interface Segregation Principle (ISP):**  
   En la subcapa `repositories/`, creas contratos aislados y minúsculos. Es un antipatrón dictar una hiper-interfaz gigantesca como `IAppGlobalBackendRepository` y que en los Formularios estés forzado a invocar parámetros que únicamente usas para Graficos Estadísticos.

5. **D - Dependency Inversion Principle (DIP):**  
   El núcleo principal del concepto: El **Dominio no depende nunca de las capas bajas de Datos** . El dominio pone los Contratos de Mando, y es la capa sucia inferior (`data/`) quien tiene la obligación de absorber, adoptar, inyectar el código y satisfacer dichos contratos sin la intervención de la lógica suprema de tu aplicación. Todo en la UI se autoalimenta puramente de un contenedor de dependencias maestro (`injection_container.dart`).
