import 'package:flutter/material.dart';

/// Entidad central de dominio para representar una categoría del catálogo.
class CatalogCategory {
  final String title;
  final String description;
  final IconData icon;
  final int count;
  final Color vibrantColor;
  final String? route;

  const CatalogCategory({
    required this.title,
    required this.description,
    required this.icon,
    required this.count,
    required this.vibrantColor,
    this.route,
  });
}
