import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:intl/intl.dart';
import 'package:get/get.dart';
import 'package:zouri_appscomerciais/utils/webservice.dart';

class SituacaoFinanceiraScreen extends StatefulWidget {
  String no;

  SituacaoFinanceiraScreen({super.key, required this.no});

  @override
  State<SituacaoFinanceiraScreen> createState() =>
      _SituacaoFinanceiraScreenState();
}

class _SituacaoFinanceiraScreenState extends State<SituacaoFinanceiraScreen> {
  List<Map<String, dynamic>> dadosFinanceiros = [];
  List<Map<String, dynamic>> filteredDadosFinanceiros = [];
  bool isLoading = true;
  bool isSearching = false;
  TextEditingController pesquisaController = TextEditingController();
  bool isAscending = true;
  String sortedColumn = 'nmdoc'; 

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

    final url = Uri.parse(
        '${Webservice.webservice}${Webservice.listaclientesdividas}no=${widget.no}&chave=${pesquisaController.text}');

    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final jsonResponse = json.decode(response.body);
        if (jsonResponse['posts'] != null) {
          final posts = jsonResponse['posts'] as List<dynamic>;
          setState(() {
            dadosFinanceiros = posts
                .map((post) => post['post'] as Map<String, dynamic>)
                .toList();
            filteredDadosFinanceiros = dadosFinanceiros;
            isLoading = false;
          });
        } else {
          setState(() {
            dadosFinanceiros = [];
            filteredDadosFinanceiros = [];
            isLoading = false;
          });
        }
      } else {
        throw Exception('Falha_carregar_data'.tr);
      }
    } catch (e) {
      setState(() {
        dadosFinanceiros = [];
        filteredDadosFinanceiros = [];
        isLoading = false;
      });
    }
  }

  void filterEncomendas(String query) {
    List<Map<String, dynamic>> filteredList = dadosFinanceiros
        .where(
            (dado) => dado['nome'].toLowerCase().contains(query.toLowerCase()))
        .toList();
    setState(() {
      filteredDadosFinanceiros = filteredList;
    });
  }

  double calcularSoma() {
    double soma = 0.0;
    for (var dado in filteredDadosFinanceiros) {
      soma += double.parse(dado['ValorTotal']);
    }
    return soma;
  }

  void ordenarLista(String coluna) {
    setState(() {
      if (sortedColumn == coluna) {
        isAscending = !isAscending;
      } else {
        sortedColumn = coluna;
        isAscending = true;
      }
      filteredDadosFinanceiros.sort((a, b) {
        int compararResultado;
        if (coluna == 'Data') {
          compararResultado = DateTime.parse(a['rdata'])
              .compareTo(DateTime.parse(b['rdata']));
        } else if (coluna == 'Data_Vencimento') {
          compararResultado = DateTime.parse(a['data_vencimento'])
              .compareTo(DateTime.parse(b['data_vencimento']));
        } else if (coluna == 'Valor_Total' || coluna == 'Valor_Pendente') {
          compararResultado = double.parse(a[coluna])
              .compareTo(double.parse(b[coluna]));
        } else {
          compararResultado = a[coluna].compareTo(b[coluna]);
        }
        return isAscending ? compararResultado : -compararResultado;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    double somaValorTotal = calcularSoma();
    return Scaffold(
      backgroundColor: const Color(0xFFE2E2E2),
      appBar: AppBar(
        backgroundColor: const Color(0xFFE2E2E2),
        title: Text('Situacao_Financeira'.tr),
        actions: [
          IconButton(
            onPressed: () {
              setState(() {
                isSearching = !isSearching;
                if (!isSearching) {
                  pesquisaController.clear();
                  filterEncomendas('');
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
                    onChanged: filterEncomendas,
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
        children: <Widget>[
          isLoading
              ? const Center(child: CircularProgressIndicator())
              : filteredDadosFinanceiros.isEmpty
                  ? SizedBox(
                      height: MediaQuery.of(context).size.height * 0.7,
                      child: Center(
                        child: Text(
                          'Sem_pesquisas_encontradas'.tr,
                        ),
                      ),
                    )
                  : Expanded(
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: DataTable(
                          columnSpacing: 20,
                          columns: [
                            DataColumn(
                              label: Text(
                                'Documento'.tr,
                                style: const TextStyle(fontWeight: FontWeight.bold),
                              ),
                              onSort: (columnIndex, ascending) {
                                ordenarLista('nmdoc');
                              },
                            ),
                            DataColumn(
                              label: Text(
                                'Data'.tr,
                                style: const TextStyle(fontWeight: FontWeight.bold),
                              ),
                              onSort: (columnIndex, ascending) {
                                ordenarLista('rdata');
                              },
                            ),
                            DataColumn(
                              label: Text(
                                'Data_Vencimento'.tr,
                                style: const TextStyle(fontWeight: FontWeight.bold),
                              ),
                              onSort: (columnIndex, ascending) {
                                ordenarLista('data_vencimento');
                              },
                            ),
                            DataColumn(
                              label: Text(
                                'Dias_Vencimento'.tr,
                                style: const TextStyle(fontWeight: FontWeight.bold),
                              ),
                              onSort: (columnIndex, ascending) {
                                ordenarLista('dias_vencimento');
                              },
                            ),
                            DataColumn(
                              label: Text(
                                'Valor_Total'.tr,
                                style: const TextStyle(fontWeight: FontWeight.bold),
                              ),
                              onSort: (columnIndex, ascending) {
                                ordenarLista('ValorTotal');
                              },
                            ),
                            DataColumn(
                              label: Text(
                                'Valor_Pendente'.tr,
                                style: const TextStyle(fontWeight: FontWeight.bold),
                              ),
                              onSort: (columnIndex, ascending) {
                                ordenarLista('etotal');
                              },
                            ),
                          ],
                          rows: filteredDadosFinanceiros
                              .map((data) => DataRow(cells: [
                                    DataCell(
                                      Text(data['nmdoc'].toString()),
                                    ),
                                    DataCell(
                                      Text(DateFormat('yyyy-MM-dd').format(
                                        DateTime.parse(data['rdata']),
                                      )),
                                    ),
                                    DataCell(
                                      Text(DateFormat('yyyy-MM-dd').format(
                                        DateTime.parse(
                                            data['data_vencimento']),
                                      )),
                                    ),
                                    DataCell(
                                      Text(data['dias_vencimento'].toString()),
                                    ),
                                    DataCell(
                                      Text(
                                        '${double.parse(data['ValorTotal']).toStringAsFixed(2)} €',
                                      ),
                                    ),
                                    DataCell(
                                      Text(
                                        '${double.parse(data['etotal']).toStringAsFixed(2)} €',
                                      ),
                                    ),
                                  ]))
                              .toList(),
                        ),
                      ),
                    ),
          filteredDadosFinanceiros.isEmpty
              ? const Text("")
              : Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text("Total: $somaValorTotal €"),
                ),
        ],
      ),
    );
  }
}
