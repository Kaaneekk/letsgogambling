import 'dart:math';
import 'package:flutter/material.dart';

class SorteioProvider extends ChangeNotifier {
  List<String> _resultado = ['❓', '❓', '❓'];
  List<String> _historico = [];

  final List<String> _itens = ['💻', '🖱️', '⌨️', '🖥️', '🎧', '📷'];

  List<String> get resultado => _resultado;
  List<String> get historico => _historico;

  String? sortear() {
    final random = Random();
    _resultado = List.generate(3, (_) => _itens[random.nextInt(_itens.length)]);
    notifyListeners();

    if (_resultado[0] == _resultado[1] && _resultado[1] == _resultado[2]) {
      final premio = 'Ganhou um ${_resultado[0]}';
      _historico.insert(0, premio);
      notifyListeners();
      return _resultado[0];
    }

    return null;
  }
}