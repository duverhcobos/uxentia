import 'package:flutter/material.dart';
import '../../domain/entities/catalog_category.dart';

/// Datasource estático para proveer las categorías del catálogo iniciales.
/// (SRP: Aísla la responsabilidad de de proveer datos de la UI).
class CatalogMockDatasource {
  static const List<CatalogCategory> categories = [
    CatalogCategory(
      title: 'Inputs Básicos',
      description: 'Botones curados, textfields interactivos y toggles fluidos.',
      icon: Icons.input_rounded,
      count: 12,
      vibrantColor: Color(0xFF3B82F6), // Azul eléctrico
      route: '/basic-inputs',
    ),
    CatalogCategory(
      title: 'Maquetación y Layout',
      description: 'Tarjetas maestras, superficies elevadas y mallas asimétricas.',
      icon: Icons.dashboard_customize_rounded,
      count: 8,
      vibrantColor: Color(0xFF8B5CF6), // Violeta vibrante
    ),
    CatalogCategory(
      title: 'Navegación',
      description: 'App bars, menús laterales y tabs con transiciones sedosas.',
      icon: Icons.explore_rounded,
      count: 5,
      vibrantColor: Color(0xFFEC4899), // Rosa magenta
    ),
    CatalogCategory(
      title: 'Feedback Visual',
      description: 'Estados de carga magnéticos, alertas y snackbars que comunican.',
      icon: Icons.notifications_active_rounded,
      count: 9,
      vibrantColor: Color(0xFFF59E0B), // Ámbar solar
    ),
    CatalogCategory(
      title: 'Visualización de Datos',
      description: 'Gráficos hermosos, tablas ordenables informativas y badges.',
      icon: Icons.insert_chart_rounded,
      count: 6,
      vibrantColor: Color(0xFF10B981), // Esmeralda fresco
    ),
    CatalogCategory(
      title: 'Componentes Compuestos',
      description: 'Formularios multi-paso complejos y módulos pre-ensamblados.',
      icon: Icons.dynamic_feed_rounded,
      count: 4,
      vibrantColor: Color(0xFF06B6D4), // Cyan brillante
    ),
  ];
}
