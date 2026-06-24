import 'package:flutter/material.dart';
import '../models/cidade_clima.dart';
import 'cidade_card.dart';

class AreaCidades extends StatelessWidget {
  final List<CidadeClima> cidades;
  final int colunas;
  final double alturaCard;

  const AreaCidades({
    super.key,
    required this.cidades,
    required this.colunas,
    required this.alturaCard,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: colunas,
        crossAxisSpacing: 15,
        mainAxisSpacing: 15,
        mainAxisExtent: alturaCard,
      ),
      itemCount: cidades.length,
      itemBuilder: (context, index) {
        return CidadeCard(cidade: cidades[index]);
      },
    );
  }
}
