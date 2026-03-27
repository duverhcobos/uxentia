import 'package:flutter/material.dart';
import '../../domain/entities/basic_input_item.dart';

/// Datasource estático puro de la categoría "Entradas Básicas". (SRP)
class BasicInputsMockDatasource {
  static const List<BasicInputItem> items = [
    BasicInputItem(
      title: 'Botones',
      description: 'Interactivos con efecto expansivo, iconos laterales, estados hover y loading.',
      icon: Icons.smart_button_rounded,
      vibrantColor: Color(0xFF3B82F6), // Azul
    ),
    BasicInputItem(
      title: 'Inputs de texto',
      description: 'Campos delineados con validación viva dinámica y alertas animadas.',
      icon: Icons.text_fields_rounded,
      vibrantColor: Color(0xFF8B5CF6), // Violeta
    ),
    BasicInputItem(
      title: 'Checkboxes',
      description: 'Selección múltiple que se rellena fluidamente al color primario.',
      icon: Icons.check_box_rounded,
      vibrantColor: Color(0xFFEC4899), // Rosa
    ),
    BasicInputItem(
      title: 'Radio buttons',
      description: 'Píldoras transversales para selección única grupal animada.',
      icon: Icons.radio_button_checked_rounded,
      vibrantColor: Color(0xFFF59E0B), // Ámbar
    ),
    BasicInputItem(
      title: 'Switches',
      description: 'Interruptores elásticos estilo iOS con rastro de arrastre.',
      icon: Icons.toggle_on_rounded,
      vibrantColor: Color(0xFF10B981), // Esmeralda
    ),
    BasicInputItem(
      title: 'Sliders',
      description: 'Deslizadores con globos levitantes (tooltip) sobre el pulgar.',
      icon: Icons.linear_scale_rounded,
      vibrantColor: Color(0xFF06B6D4), // Cyan
    ),
    BasicInputItem(
      title: 'Selectores',
      description: 'Menús de hoja inferior incrustados con búsqueda interna.',
      icon: Icons.arrow_drop_down_circle_rounded,
      vibrantColor: Color(0xFF6366F1), // Indigo
    ),
  ];
}
