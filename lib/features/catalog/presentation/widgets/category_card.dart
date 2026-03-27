import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../domain/entities/catalog_category.dart';

/// Single Responsibility: Preserva única y exclusivamente la presentación
/// y animación interactiva de la tarjeta individual de la categoría.
class CategoryCard extends StatefulWidget {
  final CatalogCategory category;

  const CategoryCard({super.key, required this.category});

  @override
  State<CategoryCard> createState() => _CategoryCardState();
}

class _CategoryCardState extends State<CategoryCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    // Animación táctil física para el "Bounce" o presión del componente
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 150),
    );
    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 0.96,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onTapDown(TapDownDetails details) => _controller.forward();

  void _onTapUp(TapUpDetails details) {
    _controller.reverse();
    if (widget.category.route != null) {
      context.push(widget.category.route!);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Próximamente: ${widget.category.title}'),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  void _onTapCancel() => _controller.reverse();

  @override
  Widget build(BuildContext context) {
    final cat = widget.category;
    final color = cat.vibrantColor;

    return GestureDetector(
      onTapDown: _onTapDown,
      onTapUp: _onTapUp,
      onTapCancel: _onTapCancel,
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOutCubic,
          padding: const EdgeInsets.all(16), // Padding reducido para 2 columnas
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(
              20,
            ), // Bordes suavizados acorde al tamaño
            border: Border.all(color: Colors.white, width: 2),
            boxShadow: [
              // Sombra de color teñida vibrante (muy sutil per elegante)
              BoxShadow(
                color: color.withValues(alpha: 0.05),
                blurRadius: 15,
                offset: Offset(0, 8),
              ),
              // Sombra estructural base suave
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.03),
                blurRadius: 5,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment
                .spaceBetween, // Usamos distribución flexible nativa
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Contenedor iconográfico con el color primario teñido al fondo
                  Container(
                    padding: const EdgeInsets.all(10), // Padding menor
                    decoration: BoxDecoration(
                      color: color.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      cat.icon,
                      size: 22,
                      color: color,
                    ), // Icono menor
                  ),
                  // Etiqueta indicadora robusta
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF1F5F9),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      '${cat.count} var', // Arreglado el interpolador finalmente
                      style: const TextStyle(
                        fontSize: 10, // Texto compacto
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF475569),
                        letterSpacing: 0.2,
                      ),
                    ),
                  ),
                ],
              ),
              const Spacer(),
              Text(
                cat.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 15, // Letra más pequeña para ajustarse a la columna
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF0F172A),
                  letterSpacing: -0.3,
                ),
              ),
              const SizedBox(height: 4), // Margen estrecho
              Text(
                cat.description,
                maxLines: 2, // Permito 2 líneas para descripciones correctas
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 12, // Letra secundaria reducida
                  color: Color(0xFF64748B),
                  height: 1.3,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
