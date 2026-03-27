import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/ui/widgets/uxentia_grid_card.dart';
import '../../data/datasources/catalog_mock_datasource.dart';
import '../widgets/catalog_header.dart';

/// Single Responsibility: Esta pantalla ahora funciona EXCLUSIVAMENTE
/// como un orquestador (Scaffold y Scroll) en lugar de un contenedor gigante de todo.
/// Conecta la data con los componentes hijos.
class CatalogScreen extends StatelessWidget {
  const CatalogScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7FC), // Fondo moderno y suave
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          // 1. Cabecera hero (componentizada)
          const SliverToBoxAdapter(child: CatalogHeader()),

          // 2. Grilla de tarjetas interactivas
          SliverPadding(
            padding: const EdgeInsets.symmetric(
              horizontal: 24.0,
              vertical: 32.0,
            ),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent:
                    220, // Fuerzos 2 columnas en móviles convencionales
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                childAspectRatio:
                    1, // Más verticales para que la info quepa bien
              ),
              delegate: SliverChildBuilderDelegate((context, index) {
                // Obtención de datos delegada al datasource responsable
                final category = CatalogMockDatasource.categories[index];

                // Mapeo unificado a componente Core UI
                return UxentiaGridCard(
                  title: category.title,
                  description: category.description,
                  icon: category.icon,
                  color: category.vibrantColor,
                  badgeText: '${category.count} var',
                  onTap: () {
                    if (category.route != null) {
                      context.push(category.route!);
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Próximamente: ${category.title}'),
                          behavior: SnackBarBehavior.floating,
                        ),
                      );
                    }
                  },
                );
              }, childCount: CatalogMockDatasource.categories.length),
            ),
          ),

          // 3. Espaciador final
          const SliverToBoxAdapter(child: SizedBox(height: 60)),
        ],
      ),
    );
  }
}
