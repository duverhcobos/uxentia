import 'package:flutter/material.dart';
import '../../../../core/ui/widgets/uxentia_grid_card.dart';
import '../../data/datasources/basic_inputs_mock_datasource.dart';
import '../widgets/basic_inputs_header.dart';

/// Single Responsibility: Esta pantalla funciona como un orquestador 
/// uniendo la cabecera, la grilla, y los datos.
class BasicInputsScreen extends StatelessWidget {
  const BasicInputsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7FC), // Fondo coherente con el catálogo
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          // 1. Cabecera dinámica
          const SliverToBoxAdapter(
            child: BasicInputsHeader(),
          ),
          
          // 2. Grilla responsiva de submódulos
          SliverPadding(
            padding: const EdgeInsets.symmetric(
              horizontal: 24.0,
              vertical: 32.0,
            ),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 220, // Igual lógica que el catálogo
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                childAspectRatio: 0.95, // Ligeramente menos cuadradas para acomodar descripciones más cortas
              ),
              delegate: SliverChildBuilderDelegate((context, index) {
                final item = BasicInputsMockDatasource.items[index];
                return UxentiaGridCard(
                  title: item.title,
                  description: item.description,
                  icon: item.icon,
                  color: item.vibrantColor,
                  onTap: () {
                    // TODO: Navegar a la muestra interactiva del input
                  },
                );
              }, childCount: BasicInputsMockDatasource.items.length),
            ),
          ),
          
          // 3. Margen final
          const SliverToBoxAdapter(child: SizedBox(height: 60)),
        ],
      ),
    );
  }
}
