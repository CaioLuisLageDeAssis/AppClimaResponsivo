import 'package:flutter/material.dart';

class PainelInformacoes extends StatelessWidget {
  const PainelInformacoes({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.blueGrey[50],
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: const Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Informações Extras', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            Divider(),
            SizedBox(height: 10),
            Text('Umidade: 65%'),
            SizedBox(height: 8),
            Text('Vento: 12 km/h'),
            SizedBox(height: 8),
            Text('Sensação térmica: 30°C'),
            SizedBox(height: 8),
            Text('Nascer do sol: 06:10'),
          ],
        ),
      ),
    );
  }
}
