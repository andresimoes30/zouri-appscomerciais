import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:zouri_appscomerciais/check_connection/dependency_injection.dart';
import 'package:zouri_appscomerciais/language/localeString.dart';
import 'package:zouri_appscomerciais/models/client.dart';
import 'package:zouri_appscomerciais/screens/auth_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:zouri_appscomerciais/screens/lista_reclamacoes_screen.dart';
import 'package:zouri_appscomerciais/screens/nova_reclamacao_screen.dart';
import 'package:zouri_appscomerciais/utils/app_routes.dart';
import 'screens/dividas_screen.dart';
import 'screens/catalogo_produtos_screen.dart';
import 'screens/encomendas_efetuadas_screen.dart';
import 'screens/fazer_encomenda_screen.dart';
import 'screens/situacao_financeira_screen.dart';
import 'screens/lista_reclamacoescliente_screen.dart';
import 'components/cart_provider.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() {
  if (Platform.isWindows) {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  }
  DependencyInjection.init(); 
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  getStringValuesSF() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? stringValue = prefs.getString('idVendedor');
    return stringValue;
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => CartProvider(),
      child: GetMaterialApp(
        translations: LocalString(),
        locale: const Locale('pt', 'PT'),
        title: 'Zouri',
         localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        DefaultCupertinoLocalizations.delegate],
        routes: {
          AppRoutes.AUTH: (ctx) => const AuthScreen(),
          AppRoutes.DIVIDAS: (ctx) => DividasScreen(
                idVendedor: '',
              ),
          AppRoutes.ENCOMENDAS_EFETUADAS: (ctx) =>
              EncomendasEfetuadasScreen(idVendedor: ''),
          AppRoutes.CATALOGO_PRODUTOS: (ctx) => const CatalogoProdutosScreen(),
          AppRoutes.FAZER_ENCOMENDA: (ctx) => FazerEncomendaScreen(
              ModalRoute.of(ctx)!.settings.arguments as Client),
          AppRoutes.SITUACAO_FINANCEIRA: (ctx) =>
              SituacaoFinanceiraScreen(no: ''),
          AppRoutes.LISTA_RECLAMACOES: (ctx) {
            return ListaReclamacoesScreen(
              idVendedor: '',
              no: '',
              estab: '',
              email: '',
            );
          },
          AppRoutes.LISTA_RECLAMACOES_CLIENTE: (ctx) =>
              ListaReclamacoesClienteScreen(
                idVendedor: '',
                no: '',
                estab: '',
                email: '',
              ),
          AppRoutes.NOVA_RECLAMACAO: (ctx) => const NovaReclamacaoScreen(),
        },
      ),
    );
  }
}
