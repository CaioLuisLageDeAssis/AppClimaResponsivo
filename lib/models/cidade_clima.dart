import 'package:flutter/material.dart';

class CidadeClima {
  final String nome;
  final int temperatura;
  final String condicao;
  final IconData icone;

  const CidadeClima({
    required this.nome,
    required this.temperatura,
    required this.condicao,
    required this.icone,
  });
}

final List<CidadeClima> listaCidades = [
  const CidadeClima(nome: 'Belo Horizonte', temperatura: 28, condicao: 'Ensolarado', icone: Icons.wb_sunny),
  const CidadeClima(nome: 'Curitiba', temperatura: 17, condicao: 'Chuvoso', icone: Icons.beach_access),
  const CidadeClima(nome: 'São Paulo', temperatura: 22, condicao: 'Nublado', icone: Icons.cloud),
  const CidadeClima(nome: 'Rio de Janeiro', temperatura: 32, condicao: 'Quente', icone: Icons.local_fire_department),
  const CidadeClima(nome: 'Porto Alegre', temperatura: 12, condicao: 'Frio', icone: Icons.ac_unit),
  const CidadeClima(nome: 'Natal', temperatura: 29, condicao: 'Vento Forte', icone: Icons.air),
];
