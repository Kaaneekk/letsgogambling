import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/sorteio_provider.dart';
import 'historico_page.dart';

class SorteioPage extends StatelessWidget {
  const SorteioPage({super.key});

  @override
  Widget build(BuildContext context) {
    final sorteio = Provider.of<SorteioProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Sorteador'),
        actions: [
          IconButton(
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const HistoricoPage()),
            ),
            icon: const Icon(Icons.history),
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: sorteio.resultado.map((item) {
                return Container(
                  margin: const EdgeInsets.all(8),
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Center(
                    child: Text(item, style: const TextStyle(fontSize: 40)),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: () {
                final ganhou = sorteio.sortear();
                if (ganhou != null) {
                  showDialog(
                    context: context,
                    builder: (_) => AlertDialog(
                      title: const Text('Parabéns! 🎉'),
                      content: Text('Você ganhou um $ganhou'),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text('OK'),
                        ),
                      ],
                    ),
                  );
                }
              },
              child: const Text('Sortear'),
            ),
          ],
        ),
      ),
    );
  }
}