import 'package:csc_picker/csc_picker.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:get/get.dart';
import 'dart:convert';
import '../models/add_client.dart';
import '../utils/webservice.dart';

class AddClientScreen extends StatefulWidget {
  final Function(AddClient) onSubmit;

  const AddClientScreen({super.key, required this.onSubmit});

  @override
  State<AddClientScreen> createState() => _AddClientScreenState();
}

class _AddClientScreenState extends State<AddClientScreen> {
  String countryValue = "";
  final nomeController = TextEditingController();

  final moradaController = TextEditingController();

  final localController = TextEditingController();

  final codpostController = TextEditingController();

  final telefoneController = TextEditingController();

  final zonaController = TextEditingController();

  final vendedorController = TextEditingController();

  final telemovelController = TextEditingController();

  final emailController = TextEditingController();

  final obsController = TextEditingController();

  final prospeccaoController = TextEditingController();

  final viesValidoController = TextEditingController();

  final nomeFiscalController = TextEditingController();

  final nifController = TextEditingController();

  final paisController = TextEditingController();

  Future<void> _submitData(BuildContext context) async {
    final newClient = AddClient(
        nif: nifController.text,
        nome: nomeController.text,
        morada: moradaController.text,
        local: localController.text,
        codpost: codpostController.text,
        telefone: telefoneController.text,
        zona: zonaController.text,
        vendedor: vendedorController.text,
        telemovel: telemovelController.text,
        email: emailController.text,
        obs: obsController.text,
        prospeccao: prospeccaoController.text,
        viesValido: viesValidoController.text,
        nomeFiscal: nomeFiscalController.text,
        pais: paisController.text
        );

    List lista = [];
    lista.add(newClient.toJson());

    Map<String, dynamic> clientsMap = {
      "cliente": lista,
    };

    String jsonString = json.encode(clientsMap);

    const url = '${Webservice.webservice}${Webservice.criarcliente}';
    final response = await http.post(
      Uri.parse(url),
      body: jsonString,
    );

    if (response.statusCode == 200) {
      Map<String, dynamic> jsonResponse = json.decode(response.body);

      int dirtyValue = jsonResponse['response']['dirty'];

      if (dirtyValue != 0) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Erro_adicionar_cliente'.tr),
            duration: const Duration(seconds: 2),
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Cliente_adicionado'.tr),
            duration: const Duration(seconds: 2),
          ),
        );
        Navigator.of(context).pop();
      }
    } else {
      print('Erro_adicionar_cliente: ${response.statusCode}'.tr);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Erro_adicionar_cliente: ${response.reasonPhrase}'.tr),
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE2E2E2),
      appBar: AppBar(
        backgroundColor: const Color(0xFFE2E2E2),
        title: Text('Adicionar_cliente'.tr),
      ),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: SingleChildScrollView(
          child: Card(
            elevation: 5,
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                children: <Widget>[
                  TextField(
                    controller: telemovelController,
                    decoration: InputDecoration(
                      labelText: 'Telemovel'.tr,
                    ),
                  ),
                  TextField(
                    controller: moradaController,
                    decoration: InputDecoration(
                      labelText: 'Morada'.tr,
                    ),
                  ),
                  TextField(
                    controller: nifController,
                    decoration: InputDecoration(
                      labelText: 'NIF'.tr,
                    ),
                  ),
                  TextField(
                    controller: localController,
                    decoration: InputDecoration(
                      labelText: 'Local'.tr,
                    ),
                  ),
                  TextField(
                    controller: codpostController,
                    decoration: InputDecoration(
                      labelText: 'Codigo_Postal'.tr,
                    ),
                  ),
                  TextField(
                    controller: obsController,
                    decoration: InputDecoration(
                      labelText: 'Observacoes'.tr,
                    ),
                  ),
                  TextField(
                    controller: emailController,
                    decoration: InputDecoration(
                      labelText: 'Email'.tr,
                    ),
                  ),
                  TextField(
                    controller: telefoneController,
                    decoration: InputDecoration(
                      labelText: 'Telefone'.tr,
                    ),
                  ),
                  TextField(
                    controller: zonaController,
                    decoration: InputDecoration(
                      labelText: 'Zona'.tr,
                    ),
                  ),
                  TextField(
                    controller: nomeController,
                    decoration: InputDecoration(
                      labelText: 'Nome'.tr,
                    ),
                  ),
                  TextField(
                    controller: nomeFiscalController,
                    decoration: InputDecoration(
                      labelText: 'Nome_Fiscal'.tr,
                    ),
                  ),
                  CSCPicker(
                    flagState: CountryFlag.ENABLE,
                    disabledDropdownDecoration: BoxDecoration(
                      borderRadius: const BorderRadius.all(Radius.circular(30)),
                      color: Colors.white,
                      border: Border.all(
                        color: Colors.grey.shade300,
                        width: 1,
                      ),
                    ),
                    showCities: false,
                    showStates: false,
                    defaultCountry: CscCountry.Portugal,
                    countryDropdownLabel: countryValue,
                    onCountryChanged: (value) {
                      setState(() {
                        countryValue = value;
                        paisController.text = value.replaceAll(RegExp(r'^.*? '), '').trim();
                      });
                    },
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        onPressed: () => _submitData(context),
                        style: TextButton.styleFrom(
                          backgroundColor: Colors.orange,
                          foregroundColor: Colors.black,
                        ),
                        child: Text("Adicionar_cliente".tr),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
