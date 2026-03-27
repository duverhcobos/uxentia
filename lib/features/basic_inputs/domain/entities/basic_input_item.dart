import 'package:flutter/material.dart';

/// Entidad de dominio que representa un componente UI específico dentro de una categoría.
class BasicInputItem {
  final String title;
  final String description;
  final IconData icon;
  final Color vibrantColor;

  const BasicInputItem({
    required this.title,
    required this.description,
    required this.icon,
    required this.vibrantColor,
  });
}
