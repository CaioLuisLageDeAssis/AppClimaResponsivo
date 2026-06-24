import 'package:flutter/material.dart';
import '../models/cidade_clima.dart';

class CidadeCard extends StatelessWidget {
  final CidadeClima cidade;

  const CidadeCard({super.key, required this.cidade});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(cidade.icone, size: 40, color: Colors.blue),
            const SizedBox(height: 10),
            Text(cidade.nome, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            Text('${cidade.temperatura}°C', style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w500)),
            Text(cidade.condicao, style: const TextStyle(color: Colors.grey)),
            const Spacer(),
            ElevatedButton(
              onPressed: () {},
              child: const Text('Ver detalhes'),
            ),
          ],
        ),
      ),
    );
  }
}
