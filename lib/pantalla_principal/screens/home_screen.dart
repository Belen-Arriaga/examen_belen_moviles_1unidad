import 'package:examen_belen/pantalla_principal/screens/registro_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/gasto.dart';
import 'detalle_screen.dart';
import '../viewmodels/gastos_viewmodel.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Control de Gastos'),
        centerTitle: true,
      ),
      body: Consumer<GastosViewModel>(
        builder: (context, vm, child) {
          if (vm.gastos.isEmpty) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.receipt_long_outlined,
                    size: 80,
                    color: Colors.grey,
                  ),
                  SizedBox(height: 12),
                  Text(
                    'No hay gastos registrados',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: Colors.grey,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Presiona el botón + para agregar uno',
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            );
          }

          return Column(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                margin: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Total general: S/. ${vm.totalGeneral.toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Totales por categoría',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Alimentación: S/. ${vm.totalPorCategoria('Alimentación').toStringAsFixed(2)}',
                    ),
                    Text(
                      'Transporte: S/. ${vm.totalPorCategoria('Transporte').toStringAsFixed(2)}',
                    ),
                    Text(
                      'Entretenimiento: S/. ${vm.totalPorCategoria('Entretenimiento').toStringAsFixed(2)}',
                    ),
                    Text(
                      'Salud: S/. ${vm.totalPorCategoria('Salud').toStringAsFixed(2)}',
                    ),
                    Text(
                      'Otros: S/. ${vm.totalPorCategoria('Otros').toStringAsFixed(2)}',
                    ),
                  ],
                ),
              ),

              Expanded(
                child: ListView.builder(
                  itemCount: vm.gastos.length,
                  itemBuilder: (context, index) {
                    final Gasto gasto = vm.gastos[index];

                    return Card(
                      margin: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      child: ListTile(
                        leading: const CircleAvatar(
                          child: Icon(Icons.attach_money),
                        ),
                        title: Text(gasto.nombre),
                        subtitle: Text(gasto.categoria),
                        trailing: Text(
                          'S/. ${gasto.monto.toStringAsFixed(2)}',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.green,
                          ),
                        ),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => DetalleScreen(gasto: gasto),
                            ),
                          );
                        },
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const RegistroScreen(),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}