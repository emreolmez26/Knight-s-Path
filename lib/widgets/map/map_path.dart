import 'package:flutter/material.dart';
import 'map_path_painter.dart';

class MapPath extends StatelessWidget {
  const MapPath({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: CustomPaint(
        painter: MapPathPainter(),
      ),
    );
  }
}