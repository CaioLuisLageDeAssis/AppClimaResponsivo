import 'package:flutter/material.dart';
import '../models/cidade_clima.dart';
import '../widgets/area_cidades.dart';
import '../widgets/painel_informacoes.dart';

class TelaClima extends StatefulWidget {
  const TelaClima({super.key});

  @override
  State<TelaClima> createState() => _TelaClimaState();
}

class _TelaClimaState extends State<TelaClima> {
  bool expandido = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Clima Agora - Responsivo'),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final largura = constraints.maxWidth;

          final celular = largura < 600;
          final tablet = largura >= 600 && largura < 900;
          final desktop = largura >= 900;

          final colunas = celular ? 1 : tablet ? 2 : 3;
          final alturaCard = celular ? 190.0 : tablet ? 200.0 : 210.0;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  celular ? 'Modo celular' : tablet ? 'Modo tablet' : 'Modo desktop',
                  style: const TextStyle(fontSize: 16, color: Colors.grey, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                
                GestureDetector(
                  onTap: () => setState(() => expandido = !expandido),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: expandido ? Colors.blue[800] : Colors.blue[600],
                      borderRadius: BorderRadius.circular(expandido ? 30 : 15),
                    ),
                    child: AspectRatio(
                      aspectRatio: celular ? 16 / 7 : 16 / 3,
                      child: Center(
                        child: FittedBox(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Row(
                                children: [
                                  const Text('Clima Agora ', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                                  Icon(expandido ? Icons.check_circle : Icons.touch_app, color: Colors.white),
                                ],
                              ),
                              const Text(
                                'Confira as condições do tempo em diversas cidades.',
                                style: TextStyle(color: Colors.white, fontSize: 14),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                
                const Text('Categorias', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                const SizedBox(height: 10),
                const Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    Chip(label: Text('Ensolarado'), avatar: Icon(Icons.wb_sunny, size: 16)),
                    Chip(label: Text('Chuvoso'), avatar: Icon(Icons.beach_access, size: 16)),
                    Chip(label: Text('Frio'), avatar: Icon(Icons.ac_unit, size: 16)),
                    Chip(label: Text('Quente'), avatar: Icon(Icons.local_fire_department, size: 16)),
                    Chip(label: Text('Nublado'), avatar: Icon(Icons.cloud, size: 16)),
                    Chip(label: Text('Vento Forte'), avatar: Icon(Icons.air, size: 16)),
                  ],
                ),
                const SizedBox(height: 25),

                if (desktop)
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        flex: 3,
                        child: AreaCidades(
                          cidades: listaCidades,
                          colunas: colunas,
                          alturaCard: alturaCard,
                        ),
                      ),
                      const SizedBox(width: 20),
                      const Expanded(
                        flex: 1,
                        child: PainelInformacoes(),
                      ),
                    ],
                  )
                else
                  Column(
                    children: [
                      AreaCidades(
                        cidades: listaCidades,
                        colunas: colunas,
                        alturaCard: alturaCard,
                      ),
                      const SizedBox(height: 20),
                      const PainelInformacoes(),
                    ],
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}
