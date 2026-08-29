import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:get/get.dart';
import 'package:zouri_appscomerciais/utils/webservice.dart';

class DividasScreen extends StatefulWidget {
  String idVendedor;

  DividasScreen({super.key, required this.idVendedor});

  @override
  State<DividasScreen> createState() => _DividasScreenState();
}

class _DividasScreenState extends State<DividasScreen> {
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
    getStringValuesSF();
  }

  getStringValuesSF() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? stringValue = prefs.getString('idVendedor');
    widget.idVendedor = stringValue!;
    carregarEncomendas();
    return stringValue;
  }

  @override
  void dispose() {
    pesquisaController.dispose();
    super.dispose();
  }

  Future<void> carregarEncomendas() async {
    setState(() {
      isLoading = true;
    });

    final url = Uri.parse(
        '${Webservice.webservice}${Webservice.dividas}?vendedor=${widget.idVendedor}&chave=${pesquisaController.text}');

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
        .where((dado) =>
            dado['nmdoc'].toLowerCase().contains(query.toLowerCase()))
        .toList();
    setState(() {
      filteredDadosFinanceiros = filteredList;
    });
  }

  void ordenarDadosFinanceiros(String coluna) {
    setState(() {
      if (sortedColumn == coluna) {
        isAscending = !isAscending;
      } else {
        sortedColumn = coluna;
        isAscending = true;
      }
      dadosFinanceiros.sort((a, b) {
        int compararResultado;
        if (coluna == 'rdata') {
          compararResultado =
              DateTime.parse(a[coluna]).compareTo(DateTime.parse(b[coluna]));
        } else if (coluna == 'data_vencimento') {
          compararResultado = DateTime.parse(a[coluna])
              .compareTo(DateTime.parse(b[coluna]));
        } else if (coluna == 'ValorTotal') {
          compararResultado =
              double.parse(a[coluna]).compareTo(double.parse(b[coluna]));
        } else if (coluna == 'etotal') {
          compararResultado =
              double.parse(a[coluna]).compareTo(double.parse(b[coluna]));
        } else {
          compararResultado = a[coluna].compareTo(b[coluna]);
        }
        return isAscending ? compararResultado : -compararResultado;
      });
    });
  }
 double getTotal() {
    return dadosFinanceiros.fold(
        0, (sum, item) => sum + double.parse(item['ValorTotal']));
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE2E2E2),
      appBar: AppBar(
        backgroundColor: const Color(0xFFE2E2E2),
        title: Text('Dividas'.tr),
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
              : dadosFinanceiros.isEmpty
                  ? Center(
                      child: Text(
                        'Sem_Encomendas_Data'.tr,
                        textAlign: TextAlign.center,
                      ),
                    )
                  : Expanded(
                      child: SingleChildScrollView(
                        scrollDirection: Axis.vertical,
                        child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: DataTable(
                            columnSpacing: 8,
                            showCheckboxColumn: false,
                            columns: [
                              DataColumn(
                                label: Expanded(
                                  child: Text(
                                    'Documento'.tr,
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                              DataColumn(
                                label: Expanded(
                                  child: GestureDetector(
                                    onTap: () =>
                                        ordenarDadosFinanceiros('rdata'),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          'Data'.tr,
                                          style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        Icon(
                                          isAscending && sortedColumn == 'rdata'
                                              ? Icons.arrow_downward
                                              : Icons.arrow_upward,
                                          size: 16,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              DataColumn(
                                label: Expanded(
                                  child: GestureDetector(
                                    onTap: () => ordenarDadosFinanceiros(
                                        'data_vencimento'),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          'Data_Vencimento'.tr,
                                          style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        Icon(
                                          isAscending &&
                                                  sortedColumn ==
                                                      'data_vencimento'
                                              ? Icons.arrow_downward
                                              : Icons.arrow_upward,
                                          size: 16,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              DataColumn(
                                label: Expanded(
                                  child: Text(
                                    'Dias_Vencimento'.tr,
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                              DataColumn(
                                label: Expanded(
                                  child: GestureDetector(
                                    onTap: () =>
                                        ordenarDadosFinanceiros('ValorTotal'),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          "Valor_Total".tr,
                                          style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        Icon(
                                          isAscending &&
                                                  sortedColumn == 'ValorTotal'
                                              ? Icons.arrow_downward
                                              : Icons.arrow_upward,
                                          size: 16,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              DataColumn(
                                label: Expanded(
                                  child: GestureDetector(
                                    onTap: () => ordenarDadosFinanceiros('etotal'),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          "Valor_Pendente".tr,
                                          style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        Icon(
                                          isAscending && sortedColumn == 'etotal'
                                              ? Icons.arrow_downward
                                              : Icons.arrow_upward,
                                          size: 16,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ],
                            rows: filteredDadosFinanceiros
                                .map((data) => DataRow(cells: [
                                      DataCell(
                                        SingleChildScrollView(
                                          scrollDirection: Axis.horizontal,
                                          child: Text(
                                            data['nmdoc'].toString(),
                                            textAlign: TextAlign.center,
                                          ),
                                        ),
                                      ),
                                      DataCell(
                                        SingleChildScrollView(
                                          scrollDirection: Axis.horizontal,
                                          child: Text(
                                            DateFormat('yyyy-MM-dd').format(
                                                DateTime.parse(data['rdata'])),
                                            textAlign: TextAlign.center,
                                          ),
                                        ),
                                      ),
                                      DataCell(
                                        SingleChildScrollView(
                                          scrollDirection: Axis.horizontal,
                                          child: Text(
                                            DateFormat('yyyy-MM-dd').format(
                                                DateTime.parse(
                                                    data['data_vencimento'])),
                                            textAlign: TextAlign.center,
                                          ),
                                        ),
                                      ),
                                      DataCell(
                                        SingleChildScrollView(
                                          scrollDirection: Axis.horizontal,
                                          child: Text(
                                            data['dias_vencimento'].toString(),
                                            textAlign: TextAlign.center,
                                          ),
                                        ),
                                      ),
                                      DataCell(
                                        SingleChildScrollView(
                                          scrollDirection: Axis.horizontal,
                                          child: Text(
                                            '${double.parse(data['ValorTotal']).toStringAsFixed(2)} €',
                                            textAlign: TextAlign.center,
                                          ),
                                        ),
                                      ),
                                      DataCell(
                                        SingleChildScrollView(
                                          scrollDirection: Axis.horizontal,
                                          child: Text(
                                            '${double.parse(data['etotal']).toStringAsFixed(2)} €',
                                            textAlign: TextAlign.center,
                                          ),
                                        ),
                                      ),
                                    ]))
                                .toList(),
                          ),
                        ),
                      ),
                    ),
                    Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Text(
                              'Total: ${getTotal().toStringAsFixed(2)} €',
                              style: const TextStyle(
                                fontSize: 15,
                              ),
                            ),
                          ),
        ],
      ),
    );
  }
}
