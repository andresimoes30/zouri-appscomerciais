import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:get/get.dart';
import 'package:zouri_appscomerciais/utils/webservice.dart';

class Produto {
  final String referencia;
  final String descricao;
  final double preco;
  final double precoTotal;
  final double quantidade;
  final String tamanho;
  final String cor;

  Produto({
    required this.referencia,
    required this.descricao,
    required this.preco,
    required this.precoTotal,
    required this.quantidade,
    required this.tamanho,
    required this.cor,
  });

  factory Produto.fromJson(Map<String, dynamic> json) {
    return Produto(
      referencia: json['ref'],
      descricao: json['design'],
      preco: double.parse(json['epv']),
      precoTotal: double.parse(json['total']),
      quantidade: double.parse(json['qtt']),
      tamanho: json['size'],
      cor: json['color'],
    );
  }
}

class DetalhesEncomendaScreen extends StatefulWidget {
  final String nome;
  final String numeroEncomenda;
  final String data;
  final String bostamp;

  const DetalhesEncomendaScreen({super.key, 
    required this.nome,
    required this.numeroEncomenda,
    required this.data,
    required this.bostamp,
  });

  @override
  _DetalhesEncomendaScreenState createState() => _DetalhesEncomendaScreenState();
}

class _DetalhesEncomendaScreenState extends State<DetalhesEncomendaScreen> {
  List<Produto> produtos = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _carregarDetalhesEncomenda();
  }

  Future<void> _carregarDetalhesEncomenda() async {
    final url = Uri.parse(
        '${Webservice.webservice}${Webservice.detalhesencomenda}bostamp=${widget.bostamp}');

    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final jsonResponse = json.decode(response.body);
        final posts = jsonResponse['posts'] as List<dynamic>;

        final detalhesEncomenda =
            posts.map((post) => post['post'] as Map<String, dynamic>).toList();

        for (int i = 0; i < detalhesEncomenda.length; i++) {
          produtos.add(Produto.fromJson(detalhesEncomenda[i]));
        }
        setState(() {
          isLoading = false;
        });
      } else {
        throw Exception('Falha_carregar_data'.tr);
      }
    } catch (e) {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE2E2E2),
      appBar: AppBar(
        title: Text('Detalhes_encomenda'.tr),
        backgroundColor: const Color(0xFFE2E2E2),
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(16.0),
              child: ListView.builder(
                itemCount: produtos.length,
                itemBuilder: (context, index) {
                  final produto = produtos[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 16.0),
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 10),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                '${'Referencia'.tr}: ${produto.referencia}',
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.grey[600],
                                ),
                              ),
                              
                            ],
                          ),const SizedBox(height: 10),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              
                              Text(
                                '${'Descricao'.tr}: ${produto.descricao}',
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.grey[600],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                '${'Preco'.tr}: ${(produto.preco).toStringAsFixed(2)} €',
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.grey[600],
                                ),
                              ),
                              Text(
                                '${'Quantidade'.tr}: ${(produto.quantidade).toStringAsFixed(0)}',
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.grey[600],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                '${'Tamanho'.tr}: ${produto.tamanho}',
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.grey[600],
                                ),
                              ),
                              Text(
                                '${'Cor'.tr}: ${produto.cor}',
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.grey[600],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
    );
  }
}
