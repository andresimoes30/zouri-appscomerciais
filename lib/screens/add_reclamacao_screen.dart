import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:zouri_appscomerciais/utils/webservice.dart';

class AddReclamacaoScreen extends StatefulWidget {
  String idVendedor;
  final String no;
  final String estab;
  final String email;

  AddReclamacaoScreen({
    super.key,
    required this.idVendedor,
    required this.no,
    required this.estab,
    required this.email,
  });

  @override
  State<AddReclamacaoScreen> createState() => _AddReclamacaoScreenState();
}

class _AddReclamacaoScreenState extends State<AddReclamacaoScreen> {
  TextEditingController textoController = TextEditingController();
  TextEditingController responsavelController = TextEditingController();

  List<File> fotos = [];

  @override
  void initState() {
    super.initState();
    getStringValuesSF();
  }

  Future<void> getStringValuesSF() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? stringValue = prefs.getString('idVendedor');
    if (stringValue != null) {
      setState(() {
        widget.idVendedor = stringValue;
      });
    }
  }

  void _pickImage(ImageSource source) async {
    try {
      if (fotos.length < 3) {
        final ImagePicker picker = ImagePicker();
        final XFile? pickedFile = await picker.pickImage(source: source);

        if (pickedFile != null) {
          setState(() {
            'recfoto${fotos.length + 1}';
            fotos.add(File(pickedFile.path));
          });
        }
      } else {
        showDialog(
          context: context,
          builder: (BuildContext context) {
            return AlertDialog(
              title: Text("Limite_fotos".tr),
              content: Text("Limite_maximo".tr),
              actions: <Widget>[
                TextButton(
                  child: const Text("OK"),
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                ),
              ],
            );
          },
        );
      }
    } catch (e) {}
  }

  void _removeImage(int index) {
    setState(() {
      fotos.removeAt(index);
    });
  }

  Future<void> _submitData(BuildContext context) async {
    final String texto = textoController.text.trim();
    final String responsavel = responsavelController.text.trim();

    if (texto.isEmpty || responsavel.isEmpty) {
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text("Campos_obrigatorios".tr),
            content: Text("Obrigatorio_preencher_campos".tr),
            actions: <Widget>[
              TextButton(
                child: const Text("OK"),
                onPressed: () {
                  Navigator.of(context).pop();
                },
              ),
            ],
          );
        },
      );
      return;
    }

    Map<String, dynamic> reclamacao = {
      "no": widget.no,
      "estab": widget.estab,
      "vendedor": widget.idVendedor,
      "texto": texto,
      "tipo_cliente": "C",
      "responsavel": responsavel,
      "email": widget.email,
    };

    var request = http.MultipartRequest('POST',
        Uri.parse('${Webservice.webservice}${Webservice.addreclamacao}'));

    request.fields['data'] = jsonEncode(reclamacao);

    for (int i = 0; i < fotos.length; i++) {
      var file = fotos[i];
      var stream = http.ByteStream(file.openRead());
      var length = await file.length();
      var multipartFile = http.MultipartFile('recfoto${i + 1}', stream, length,
          filename: file.path.split('/').last);
      request.files.add(multipartFile);
    }

    try {
      var streamedResponse = await request.send();
      var response = await http.Response.fromStream(streamedResponse);

      if (response.statusCode == 200) {
        Navigator.of(context).pop(true);
      } else {}
    } catch (e) {
      print('Erro_reclamacao'.tr);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE2E2E2),
      appBar: AppBar(
        title: Text('Adicionar_Reclamacao'.tr),
        backgroundColor: const Color(0xFFE2E2E2),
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
                    controller: textoController,
                    decoration: InputDecoration(
                      labelText: 'Descricao'.tr,
                    ),
                  ),
                  TextField(
                    controller: responsavelController,
                    decoration: InputDecoration(
                      labelText: 'Responsavel'.tr,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text('Fotos'.tr),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 10,
                    children: fotos.asMap().entries.map((entry) {
                      int index = entry.key;
                      File foto = entry.value;
                      return Stack(
                        children: [
                          Image.file(
                            foto,
                            width: 100,
                            height: 100,
                            fit: BoxFit.cover,
                          ),
                          Positioned(
                            right: 0,
                            top: 0,
                            child: GestureDetector(
                              onTap: () => _removeImage(index),
                              child: Container(
                                color: Colors.black54,
                                child: const Icon(
                                  Icons.close,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ],
                      );
                    }).toList(),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      ElevatedButton(
                        onPressed: () => _pickImage(ImageSource.camera),
                        style: TextButton.styleFrom(
                          backgroundColor: const Color(0xFFE2E2E2),
                          foregroundColor: Colors.black,
                        ),
                        child: Text('Tirar_foto'.tr),
                      ),
                      ElevatedButton(
                        onPressed: () => _pickImage(ImageSource.gallery),
                        style: TextButton.styleFrom(
                          backgroundColor: const Color(0xFFE2E2E2),
                          foregroundColor: Colors.black,
                        ),
                        child: Text('Importar_foto'.tr),
                      ),
                    ],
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
                        child: Text("Adicionar_Reclamacao".tr),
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
