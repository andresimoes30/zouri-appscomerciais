import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:get/get.dart';

import '../models/reclamacao.dart';

class NovaReclamacaoScreen extends StatefulWidget {
  const NovaReclamacaoScreen({super.key});

  @override
  _NovaReclamacaoScreenState createState() => _NovaReclamacaoScreenState();
}

class _NovaReclamacaoScreenState extends State<NovaReclamacaoScreen> {
  File? _imagem;
  TextEditingController responsavelController = TextEditingController();
  TextEditingController descricaoController = TextEditingController();
  TextEditingController respostaController = TextEditingController();
  DateTime? data;

  Future<void> _selecionarImagem() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      setState(() {
        _imagem = File(pickedFile.path);
      });
    }
  }

  void _adicionarReclamacao() {
    String responsavel = responsavelController.text;
    String descricao = descricaoController.text;
    String resposta = respostaController.text;

    final novaReclamacao = Reclamacao(
      responsavel: responsavel,
      descricao: descricao,
      resposta: resposta,
      imagem: _imagem,
      data: DateTime.now(),
    );

    Navigator.of(context).pop(novaReclamacao);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Nova_Reclamacao'.tr),
      ),
      body: Padding(
  padding: const EdgeInsets.all(10.0),
  child: Card(
    elevation: 5,
    child: Padding(
      padding: const EdgeInsets.all(10),
      child: SingleChildScrollView( 
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
                TextField(
                  controller: responsavelController,
                  decoration: InputDecoration(labelText: '${'Responsavel'.tr}:'),
                ),
                TextField(
                  controller: descricaoController,
                  decoration: InputDecoration(labelText: "${'Descricao'.tr}:"),
                ),
                TextField(
                  controller: respostaController,
                  decoration: InputDecoration(labelText: "${'Resposta'.tr}:"),
                ),
                const SizedBox(height: 10),
                _imagem != null
                    ? Image.file(
                        _imagem!,
                        height: 150,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      )
                    : Container(),
                const SizedBox(height: 10),
                GestureDetector(
                  onTap: _selecionarImagem,
                  child: Container(
                    color: Colors.grey[300],
                    width: double.infinity,
                    padding: const EdgeInsets.all(10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.camera_alt),
                        const SizedBox(width: 10),
                        Text('Selecionar_foto'.tr),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Center(
                  child: ElevatedButton(
                    onPressed: _adicionarReclamacao,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      foregroundColor: Colors.black,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 30,
                        vertical: 8,
                      ),
                    ),
                    child: Text('Adicionar_Reclamacao'.tr),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ));
  }
}
