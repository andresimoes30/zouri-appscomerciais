import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:zouri_appscomerciais/screens/clients_screen.dart';
import '../models/auth.dart';
import 'package:get/get.dart';
import 'package:flag/flag.dart';

class AuthForm extends StatefulWidget {
  const AuthForm({super.key});

  @override
  State<AuthForm> createState() => _AuthFormState();
}

class _AuthFormState extends State<AuthForm> {
  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;
  String currentFlag = 'PT'; 

  final Map<String, String> _authData = {
    'username': '',
    'password': '',
  };

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }
    _formKey.currentState!.save();
    setState(() {
      _isLoading = true;
    });

    try {
      final responseMessage =
          await login(_authData['username']!, _authData['password']!);

      setState(() {
        _isLoading = false;
      });

      bool isLoginSuccess = responseMessage.contains('"posts":[{"post":');
      String? idVendedor;
      String? ativo;

      if (isLoginSuccess) {
        final jsonResponse = json.decode(responseMessage);
        final post = jsonResponse['posts'][0]['post'];
        idVendedor = post['id_vendedor'];
        ativo = post['ativo'];

        if (!['1', '2', '4', '6'].contains(ativo)) {
          isLoginSuccess = false;
        }
      }

      showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text(isLoginSuccess ? 'Login_Sucesso'.tr : 'Login_Falhou'.tr),
          content: SingleChildScrollView(
            child: isLoginSuccess
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('ID do Vendedor: $idVendedor'),
                      Text('Ativo: $ativo'),
                    ],
                  )
                : responseMessage.contains('"posts":[{"post":') &&
                        !['1', '2', '4', '6'].contains(ativo)
                    ? Text('Utilizador_inativo'.tr)
                    : Text('Username_Password_Invalido'.tr),
          ),
          actions: [
            TextButton(
              onPressed: () async {
                Navigator.of(ctx).pop();
                if (isLoginSuccess) {
                  SharedPreferences prefs =
                      await SharedPreferences.getInstance();
                  prefs.setString('idVendedor', "$idVendedor");
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(
                        builder: (ctx) =>
                            ClientsScreen(idVendedor: idVendedor.toString())),
                  );
                }
              },
              child: const Text('OK'),
            ),
          ],
        ),
      );
    } catch (error) {
      setState(() {
        _isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Falha_Conectar_Servidor'.tr),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final deviceSize = MediaQuery.of(context).size;
    return Card(
      elevation: 8,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      child: Container(
        padding: const EdgeInsets.all(16),
        width: deviceSize.width * 0.7,
        constraints: const BoxConstraints(maxHeight: 350),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                decoration: InputDecoration(labelText: 'Username'.tr),
                keyboardType: TextInputType.name,
                onSaved: (username) => _authData['username'] = username ?? '',
                validator: (username) {
                 username = username ?? '';
                  if (username.isEmpty) {
                    return 'Username_Invalido.'.tr;
                  }
                  return null;
                },
              ),
              TextFormField(
                decoration:  InputDecoration(labelText: 'Password'.tr),
                keyboardType: TextInputType.name,
                obscureText: true,
                controller: _passwordController,
                onSaved: (password) => _authData['password'] = password ?? '',
                validator: (password) {
                   password = password ?? '';
                  if (password.isEmpty) {
                    return 'Password_Invalida'.tr;
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              _isLoading
                  ? const CircularProgressIndicator()
                  : ElevatedButton(
                      onPressed: _submit,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 30,
                          vertical: 12,
                        ),
                      ),
                      child: Text('Entrar'.tr),
                    ),
              _createLanguageSelection(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _createLanguageSelection(BuildContext context) {
    return ListTile(
      leading: Flag.fromString(currentFlag, height: 26, width: 40, fit: BoxFit.fill),
      title: const Text(''),
      onTap: () {
        showDialog(
          context: context,
          builder: (BuildContext context) {
            return SimpleDialog(
              title: Text('Selecionar_Idioma'.tr),
              children: [
                SimpleDialogOption(
                  onPressed: () {
                    Locale newLocale = const Locale('pt', 'PT');
                    Navigator.pop(context);
                    _changeLanguage(context, newLocale, 'PT');
                  },
                  child: Row(
                    children: [
                      const Flag.fromString('PT', height: 20, width: 30, fit: BoxFit.fill),
                      const SizedBox(width: 8),
                      Text('Portugues'.tr),
                    ],
                  ),
                ),
                SimpleDialogOption(
                  onPressed: () {
                    Locale newLocale = const Locale('en', 'US');
                    Navigator.pop(context);
                    _changeLanguage(context, newLocale, 'US');
                  },
                  child: Row(
                    children: [
                      const Flag.fromString('US', height: 20, width: 30, fit: BoxFit.fill),
                      const SizedBox(width: 8),
                      Text('Ingles'.tr),
                    ],
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _changeLanguage(BuildContext context, Locale newLocale, String flagCode) {
    setState(() {
      Get.updateLocale(newLocale);
      currentFlag = flagCode;
    });
  }
}
