import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:intl/intl.dart';
import 'package:zouri_appscomerciais/models/add_lista.dart';
import 'package:get/get.dart';

import 'package:zouri_appscomerciais/screens/add_reclamacao_screen.dart';
import 'package:zouri_appscomerciais/utils/webservice.dart';

class ListaReclamacoesClienteScreen extends StatefulWidget {
  String idVendedor;
  final String no;
  final String estab;
  final String email;

  ListaReclamacoesClienteScreen({
    super.key,
    required this.idVendedor,
    required this.no,
    required this.estab,
    required this.email,
  });

  @override
  State<ListaReclamacoesClienteScreen> createState() =>
      _ListaReclamacoesClienteScreenState();
}

class _ListaReclamacoesClienteScreenState extends State<ListaReclamacoesClienteScreen> {
  List<Map<String, dynamic>> listaReclamacoes = [];
  List<Map<String, dynamic>> filteredListaReclamacoes = [];
  bool isLoading = true;
  bool isSearching = false;
  TextEditingController pesquisaController = TextEditingController();
  bool isAscendingNumero = true;
  bool isAscendingData = true;
  String sortedColumn = 'cc_numero';

  @override
  void initState() {
    super.initState();
    carregarListaDividas();
  }

  @override
  void dispose() {
    pesquisaController.dispose();
    super.dispose();
  }

  Future<void> carregarListaDividas() async {
    setState(() {
      isLoading = true;
    });

    final url = Uri.parse('${Webservice.webservice}${Webservice.listareclamacoes}no=${widget.no}');

    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final jsonResponse = json.decode(response.body);
        if (jsonResponse['posts'] != null) {
          final posts = jsonResponse['posts'] as List<dynamic>;
          setState(() {
            listaReclamacoes = posts.map((post) => post['post'] as Map<String, dynamic>).toList();
            filteredListaReclamacoes = listaReclamacoes;
            isLoading = false;
          });
        } else {
          setState(() {
            listaReclamacoes = [];
            filteredListaReclamacoes = [];
            isLoading = false;
          });
        }
      } else {
        throw Exception('Falha_carregar_data'.tr);
      }
    } catch (e) {
      setState(() {
        listaReclamacoes = [];
        filteredListaReclamacoes = [];
        isLoading = false;
      });
    }
  }

  void filterReclamacoes(String query) {
    List<Map<String, dynamic>> filteredList = listaReclamacoes
        .where((dado) => dado['cc_responsavel'].toLowerCase().contains(query.toLowerCase()))
        .toList();
    setState(() {
      filteredListaReclamacoes = filteredList;
    });
  }

  void _addLista(AddLista newLista) {
    setState(() {});
  }

  void _openAddReclamacaoScreen() async {
    final result = await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => AddReclamacaoScreen(
          idVendedor: widget.idVendedor,
          no: widget.no,
          estab: widget.estab,
          email: widget.email,
        ),
      ),
    );

    if (result == true) {
      carregarListaDividas();
    }
  }

  void ordenarListaReclamacoes(String coluna) {
    setState(() {
      if (sortedColumn == coluna) {
        if (coluna == 'cc_numero') {
          isAscendingNumero = !isAscendingNumero;
        } else if (coluna == 'cc_data') {
          isAscendingData = !isAscendingData;
        }
      } else {
        sortedColumn = coluna;
        isAscendingNumero = coluna == 'cc_numero';
        isAscendingData = coluna == 'cc_data';
      }

      filteredListaReclamacoes.sort((a, b) {
        int compararResultado;
        if (coluna == 'cc_numero') {
          compararResultado = int.parse(a[coluna]).compareTo(int.parse(b[coluna]));
          return isAscendingNumero ? compararResultado : -compararResultado;
        } else if (coluna == 'cc_data') {
          compararResultado = DateTime.parse(a[coluna]).compareTo(DateTime.parse(b[coluna]));
          return isAscendingData ? compararResultado : -compararResultado;
        } else {
          compararResultado = a[coluna].compareTo(b[coluna]);
          return isAscendingNumero ? compararResultado : -compararResultado;
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE2E2E2),
      appBar: AppBar(
        title: Text('Lista_reclamacoes'.tr),
        backgroundColor: const Color(0xFFE2E2E2),
        actions: [
          IconButton(
            onPressed: () {
              setState(() {
                isSearching = !isSearching;
                if (!isSearching) {
                  pesquisaController.clear();
                  filterReclamacoes('');
                }
              });
            },
            icon: Icon(isSearching ? Icons.close : Icons.search),
          ),
        ],
        bottom: isSearching
            ? PreferredSize(
                preferredSize: const Size.fromHeight(60.0),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TextField(
                    controller: pesquisaController,
                    onChanged: filterReclamacoes,
                    decoration: InputDecoration(
                      labelText: "Pesquisar_pelo_nome".tr,
                      hintText: "${"Pesquisar".tr}...",
                      prefixIcon: const Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ),
              )
            : null,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: _buildFixedTitle(),
          ),
          Expanded(
            child: isLoading
                ? const Center(child: CircularProgressIndicator())
                : filteredListaReclamacoes.isEmpty
                    ? Center(
                        child: Text(
                          'Sem_Reclamacoes_Encontradas'.tr,
                          textAlign: TextAlign.center,
                        ),
                      )
                    : ListView.builder(
                        itemCount: filteredListaReclamacoes.length,
                        itemBuilder: (context, index) {
                          final reclamacao = filteredListaReclamacoes[index];
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              _buildReclamacaoHeader(reclamacao),
                              if (reclamacao['expanded'] ?? false)
                                _buildReclamacaoDetails(reclamacao),
                            ],
                          );
                        },
                      ),
          ),
        ],
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 20.0),
        child: FloatingActionButton(
          onPressed: _openAddReclamacaoScreen,
          backgroundColor: Colors.orange,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30.0),
          ),
          child: const Icon(Icons.add),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }

  Widget _buildFixedTitle() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: <Widget>[
        GestureDetector(
          onTap: () => ordenarListaReclamacoes('cc_numero'),
          child: Row(
            children: [
              const Text('Número'),
              Icon(
                isAscendingNumero && sortedColumn == 'cc_numero'
                    ? Icons.arrow_downward
                    : Icons.arrow_upward,
              ),
            ],
          ),
        ),
        GestureDetector(
          onTap: () => ordenarListaReclamacoes('cc_data'),
          child: Row(
            children: [
              const Text('Data'),
              Icon(
                isAscendingData && sortedColumn == 'cc_data'
                    ? Icons.arrow_downward
                    : Icons.arrow_upward,
              ),
            ],
          ),
        ),
        const Text('Estado'),
      ],
    );
  }

  Widget _buildReclamacaoHeader(Map<String, dynamic> reclamacao) {
    return ListTile(
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          Text(reclamacao['cc_numero'].toString()),
          Text(DateFormat('dd/MM/yyyy').format(DateTime.parse(reclamacao['cc_data']))),
          Text(reclamacao['estado_desc'].toString()),
        ],
      ),
      onTap: () {
        setState(() {
          reclamacao['expanded'] = !(reclamacao['expanded'] ?? false);
        });
      },
    );
  }

  Widget _buildReclamacaoDetails(Map<String, dynamic> reclamacao) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16.0, 0, 16.0, 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          _buildDetailRow('Reclamação:', reclamacao['cc_texto'].toString()),
          _buildDetailRow('Resposta:', reclamacao['cc_resposta'].toString()),
          const Divider(),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.start,
            ),
          ),
        ],
      ),
    );
  }
}
