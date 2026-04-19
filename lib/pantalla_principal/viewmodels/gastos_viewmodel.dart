import 'package:flutter/material.dart';
import '../../models/gasto.dart';

class GastosViewModel extends ChangeNotifier {
  final List<Gasto> _gastos = [];

  List<Gasto> get gastos => _gastos;

  void agregarGasto(Gasto gasto) {
    _gastos.add(gasto);
    notifyListeners();
  }

  double get totalGeneral {
    double total = 0;
    for (var gasto in _gastos) {
      total += gasto.monto;
    }
    return total;
  }

  double totalPorCategoria(String categoria) {
    double total = 0;
    for (var gasto in _gastos) {
      if (gasto.categoria == categoria) {
        total += gasto.monto;
      }
    }
    return total;
  }
}