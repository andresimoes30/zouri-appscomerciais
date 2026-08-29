import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:get/get.dart';
import 'package:zouri_appscomerciais/utils/webservice.dart';
import 'package:flutter/cupertino.dart';
import 'detalhes_encomenda_screen.dart';

class EncomendasEfetuadasScreen extends StatefulWidget {
  String idVendedor;

  EncomendasEfetuadasScreen({super.key, required this.idVendedor});

  @override
  State<EncomendasEfetuadasScreen> createState() =>
      _EncomendasEfetuadasScreenState();
}

class _EncomendasEfetuadasScreenState extends State<EncomendasEfetuadasScreen> {
  List<Map<String, dynamic>> dadosFinanceiros = [];
  late DateTime dataInicio;
  late DateTime dataFim;
  bool isLoading = true;
  bool isAscending = true;
  String sortedColumn = 'dataobra';

  final TextEditingController _controllerDataInicio = TextEditingController();
  final TextEditingController _controllerDataFim = TextEditingController();

  @override
  void initState() {
    super.initState();
    dataFim = DateTime.now();
    dataInicio = DateTime(dataFim.year, dataFim.month - 1, dataFim.day);

    _controllerDataInicio.text = DateFormat('dd/MM/yyyy').format(dataInicio);
    _controllerDataFim.text = DateFormat('dd/MM/yyyy').format(dataFim);

    getStringValuesSF();
  }

  getStringValuesSF() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? stringValue = prefs.getString('idVendedor');
    print("2 $stringValue");
    widget.idVendedor = stringValue!;
    carregarEncomendas();
    return stringValue;
  }

  Future<void> carregarEncomendas() async {
    setState(() {
      isLoading = true;
    });

    final formatter = DateFormat('yyyy-MM-dd');
    final url = Uri.parse(
        '${Webservice.webservice}${Webservice.encomendasefetuadas}vendedor=${widget.idVendedor}&dataini=${formatter.format(dataInicio)}&datafim=${formatter.format(dataFim)}');

    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final jsonResponse = json.decode(response.body);
        final posts = jsonResponse['posts'] as List<dynamic>;
        setState(() {
          dadosFinanceiros = posts
              .map((post) => post['post'] as Map<String, dynamic>)
              .toList();
          isLoading = false;
        });
      } else {
        throw Exception('Falha_carregar_data'.tr);
      }
    } catch (e) {
      setState(() {
        dadosFinanceiros = [];
        isLoading = false;
      });
    }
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
        if (coluna == 'dataobra') {
          compararResultado =
              DateTime.parse(a[coluna]).compareTo(DateTime.parse(b[coluna]));
        } else if (coluna == 'etotaldeb') {
          compararResultado =
              double.parse(a[coluna]).compareTo(double.parse(b[coluna]));
        } else {
          compararResultado = a[coluna].compareTo(b[coluna]);
        }
        return isAscending ? compararResultado : -compararResultado;
      });
    });
  }

  void _selecionarData(BuildContext context, bool isStartDate) async {
    if (Theme.of(context).platform == TargetPlatform.iOS) {
      showModalBottomSheet(
        context: context,
        builder: (BuildContext builder) {
          return Container(
            height: 350.0,
            color: Colors.white,
            child: Column(
              children: [
                SizedBox(
                  height: 260,
                  child: CupertinoDatePicker(
                    initialDateTime: isStartDate ? dataInicio : dataFim,
                    mode: CupertinoDatePickerMode.date,
                    onDateTimeChanged: (DateTime picked) {
                      setState(() {
                        if (isStartDate) {
                          dataInicio = picked;
                          _controllerDataInicio.text =
                              DateFormat('dd/MM/yyyy').format(dataInicio);
                        } else {
                          dataFim = picked;
                          _controllerDataFim.text =
                              DateFormat('dd/MM/yyyy').format(dataFim);
                        }
                      });
                    },
                  ),
                ),
                CupertinoButton(
                  child: const Text('OK'),
                  onPressed: () {
                    Navigator.of(context).pop();
                    carregarEncomendas();
                  },
                ),
              ],
            ),
          );
        },
      );
    } else {
      final DateTime? picked = await showDatePicker(
        context: context,
        initialDate: isStartDate ? dataInicio : dataFim,
        firstDate: DateTime(2000),
        lastDate: DateTime.now(),
        locale: Get.locale,
      );
      if (picked != null && picked != (isStartDate ? dataInicio : dataFim)) {
        setState(() {
          if (isStartDate) {
            dataInicio = picked;
            _controllerDataInicio.text =
                DateFormat('dd/MM/yyyy').format(dataInicio);
          } else {
            dataFim = picked;
            _controllerDataFim.text = DateFormat('dd/MM/yyyy').format(dataFim);
          }
        });
      }
    }
  }

  double getTotal() {
    return dadosFinanceiros.fold(
        0, (sum, item) => sum + double.parse(item['etotaldeb']));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE2E2E2),
      appBar: AppBar(
        title: Text('Encomendas_Efetuadas'.tr),
        backgroundColor: const Color(0xFFE2E2E2),
        actions: <Widget>[
          IconButton(
            icon: const Icon(Icons.filter_alt),
            onPressed: () {
              _exibirFiltroData(context);
            },
          ),
        ],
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
                      child: Column(
                        children: [
                          Expanded(
                            child: ListView.builder(
                              itemCount: dadosFinanceiros.length + 1,
                              itemBuilder: (context, index) {
                                if (index == 0) {
                                  return Padding(
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 8.0, horizontal: 16.0),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: <Widget>[
                                        Expanded(
                                          flex: 1,
                                          child: GestureDetector(
                                            onTap: () =>
                                                ordenarDadosFinanceiros(
                                                    'dataobra'),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Text(
                                                  'Data'.tr,
                                                  style: const TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                                Icon(
                                                  isAscending &&
                                                          sortedColumn ==
                                                              'dataobra'
                                                      ? Icons.arrow_downward
                                                      : Icons.arrow_upward,
                                                  size: 16,
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        Expanded(
                                          flex: 1,
                                          child: Text(
                                            'Documento'.tr,
                                            textAlign: TextAlign.center,
                                            style: const TextStyle(
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                        Expanded(
                                          flex: 1,
                                          child: GestureDetector(
                                            onTap: () =>
                                                ordenarDadosFinanceiros(
                                                    'etotaldeb'),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Text(
                                                  'Valor'.tr,
                                                  style: const TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                                Icon(
                                                  isAscending &&
                                                          sortedColumn ==
                                                              'etotaldeb'
                                                      ? Icons.arrow_downward
                                                      : Icons.arrow_upward,
                                                  size: 16,
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                }
                                final data = dadosFinanceiros[index - 1];
                                return InkWell(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            DetalhesEncomendaScreen(
                                          nome: data['nome'].toString(),
                                          numeroEncomenda:
                                              data['documento'].toString(),
                                          data: DateFormat('yyyy-MM-dd').format(
                                              DateTime.parse(data['dataobra'])),
                                          bostamp: data['bostamp'].toString(),
                                        ),
                                      ),
                                    );
                                  },
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: <Widget>[
                                            Expanded(
                                              flex: 1,
                                              child: Text(
                                                DateFormat('yyyy-MM-dd').format(
                                                    DateTime.parse(
                                                        data['dataobra'])),
                                                textAlign: TextAlign.center,
                                              ),
                                            ),
                                            Expanded(
                                              flex: 1,
                                              child: Text(
                                                data['documento'].toString(),
                                                textAlign: TextAlign.center,
                                              ),
                                            ),
                                            Expanded(
                                              flex: 1,
                                              child: Text(
                                                '${double.parse(data['etotaldeb']).toStringAsFixed(2)} €',
                                                textAlign: TextAlign.center,
                                              ),
                                            ),
                                          ],
                                        ),
                                        Padding(
                                          padding:
                                              const EdgeInsets.only(top: 8.0),
                                          child: RichText(
                                            text: TextSpan(
                                              children: [
                                                TextSpan(
                                                  text: "${"Nome".tr}:",
                                                  style: const TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                    color: Colors.black,
                                                  ),
                                                ),
                                                TextSpan(
                                                  text: data['nome'].toString(),
                                                  style: const TextStyle(
                                                    fontWeight:
                                                        FontWeight.normal,
                                                    color: Colors.black,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        const SizedBox(height: 10),
                                      ],
                                    ),
                                  ),
                                );
                              },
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
                    ),
        ],
      ),
    );
  }

  void _exibirFiltroData(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (BuildContext context, setState) {
            return AlertDialog(
              title: Text('Filtrar_por_data'.tr),
              content: ConstrainedBox(
                constraints: BoxConstraints(
                    maxHeight: MediaQuery.of(context).size.height * 0.4),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    TextField(
                      controller: _controllerDataInicio,
                      readOnly: true,
                      onTap: () => _selecionarData(context, true),
                      decoration: InputDecoration(
                        labelText: 'Data_Inicio'.tr,
                        suffixIcon: const Icon(Icons.calendar_today),
                      ),
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: _controllerDataFim,
                      readOnly: true,
                      onTap: () => _selecionarData(context, false),
                      decoration: InputDecoration(
                        labelText: 'Data_Fim'.tr,
                        suffixIcon: const Icon(Icons.calendar_today),
                      ),
                    ),
                  ],
                ),
              ),
              actions: <Widget>[
                TextButton(
                  child: Text('Filtrar'.tr),
                  onPressed: () {
                    Navigator.of(context).pop();
                    carregarEncomendas();
                  },
                ),
              ],
            );
          },
        );
      },
    );
  }
}
