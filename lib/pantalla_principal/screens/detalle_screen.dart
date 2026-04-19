import 'package:flutter/material.dart';
import '../../models/gasto.dart';

class DetalleScreen extends StatelessWidget {
  final Gasto gasto;

  const DetalleScreen({
    super.key,
    required this.gasto,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalle del Gasto'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Card(
          elevation: 3,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(
                  Icons.receipt_long,
                  size: 48,
                ),
                const SizedBox(height: 16),

                _itemDetalle(
                  titulo: 'Nombre del gasto',
                  valor: gasto.nombre,
                ),
                const SizedBox(height: 12),

                _itemDetalle(
                  titulo: 'Categoría',
                  valor: gasto.categoria,
                ),
                const SizedBox(height: 12),

                _itemDetalle(
                  titulo: 'Monto',
                  valor: 'S/. ${gasto.monto.toStringAsFixed(2)}',
                ),
                const SizedBox(height: 12),

                _itemDetalle(
                  titulo: 'Descripción',
                  valor: gasto.descripcion.trim().isEmpty
                      ? 'Sin descripción'
                      : gasto.descripcion,
                ),
                const SizedBox(height: 12),

                _itemDetalle(
                  titulo: 'Fecha y hora de registro',
                  valor: _formatearFecha(gasto.fechaRegistro),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _itemDetalle({
    required String titulo,
    required String valor,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          titulo,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: Colors.grey,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          valor,
          style: const TextStyle(
            fontSize: 18,
          ),
        ),
      ],
    );
  }

  String _formatearFecha(DateTime fecha) {
    final dia = fecha.day.toString().padLeft(2, '0');
    final mes = fecha.month.toString().padLeft(2, '0');
    final anio = fecha.year.toString();

    final hora = fecha.hour.toString().padLeft(2, '0');
    final minuto = fecha.minute.toString().padLeft(2, '0');

    return '$dia/$mes/$anio  $hora:$minuto';
  }
}