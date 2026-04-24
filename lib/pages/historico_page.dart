import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/sorteio_provider.dart';

class HistoricoPage extends StatelessWidget {
  const HistoricoPage({super.key});

  @override
  Widget build(BuildContext context) {
    final sorteio = Provider.of<SorteioProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Histórico'),
      ),
      body: sorteio.historico.isEmpty
          ? const Center(child: Text('Nenhuma vitória ainda!'))
          : ListView.builder(
              itemCount: sorteio.historico.length,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: const Icon(Icons.emoji_events, color: Colors.amber),
                  title: Text(sorteio.historico[index]),
                );
              },
            ),
    );
  }
}