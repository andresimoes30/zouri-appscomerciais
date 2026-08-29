import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CriarReclamacaoScreen extends StatefulWidget {
  const CriarReclamacaoScreen({super.key});

  @override
  _CriarReclamacaoScreenState createState() => _CriarReclamacaoScreenState();
}

class _CriarReclamacaoScreenState extends State<CriarReclamacaoScreen> {
  final TextEditingController _descricaoController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Criar_Reclamacao".tr),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: _descricaoController,
              decoration: InputDecoration(
                labelText: 'Descricao_reclamacao'.tr,
              ),
              maxLines: 3,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context); 
              },
              child: Text('Guardar'.tr),
            ),
          ],
        ),
      ),
    );
  }
}
