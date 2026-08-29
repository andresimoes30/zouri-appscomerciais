import 'package:flutter/material.dart';
import '../utils/app_routes.dart';
import 'package:get/get.dart';
import 'package:flag/flag.dart';

class MainDrawer extends StatelessWidget {
  const MainDrawer({super.key});

  Widget _createItem(IconData icon, String label, Function() onTap) {
    return ListTile(
      leading: Icon(
        icon,
        size: 26,
      ),
      title: Text(
        label,
        style: const TextStyle(
          fontFamily: 'RobotoCondensed',
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
      onTap: onTap,
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 270,
      child: Drawer(
        child: Column(
          children: [
            Container(
              height: 70,
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              color: Colors.orange,
              alignment: Alignment.center,
              child: Text(
                "Zouri".tr,
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 18,
                  color: Colors.white,
                ),
              ),
            ),
            const SizedBox(height: 5),
            _createItem(
              Icons.monetization_on,
              'Dividas'.tr,
              () => Navigator.of(context).pushNamed(AppRoutes.DIVIDAS),
            ),
            _createItem(
              Icons.local_shipping,
              'Encomendas_Efetuadas'.tr,
              () => Navigator.of(context)
                  .pushNamed(AppRoutes.ENCOMENDAS_EFETUADAS),
            ),
            _createItem(
              Icons.shopping_cart,
              'Catalogo_de_produtos'.tr,
              () =>
                  Navigator.of(context).pushNamed(AppRoutes.CATALOGO_PRODUTOS),
            ),
            _createItem(
              Icons.format_list_bulleted,
              'Lista_reclamacoes'.tr,
              () =>
                  Navigator.of(context).pushNamed(AppRoutes.LISTA_RECLAMACOES),
            ),
            _createLanguageSelection(context),
          ],
        ),
      ),
    );
  }

  Widget _createLanguageSelection(BuildContext context) {
    return ListTile(
      leading: const Icon(Icons.language, size: 26),
      title: Text(
        'Idioma'.tr,
        style: const TextStyle(
          fontFamily: 'RobotoCondensed',
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
      onTap: () {
        showDialog(
          context: context,
          builder: (BuildContext context) {
            return SimpleDialog(
              backgroundColor: const Color(0xFFE2E2E2),
              title: Text('Selecionar_Idioma'.tr),
              children: [
                SimpleDialogOption(
                  onPressed: () {
                    Locale newLocale = const Locale('pt', 'PT');
                    Navigator.pop(context);
                    _changeLanguage(context, newLocale);
                  },
                  child: Row(
                    children: [
                      const Flag.fromString('PT',
                          height: 20, width: 30, fit: BoxFit.fill),
                      const SizedBox(width: 8),
                      Text('Portugues'.tr),
                    ],
                  ),
                ),
                SimpleDialogOption(
                  onPressed: () {
                    Locale newLocale = const Locale('en', 'EN');
                    Navigator.pop(context);
                    _changeLanguage(context, newLocale);
                  },
                  child: Row(
                    children: [
                      const Flag.fromString('US',
                          height: 20, width: 30, fit: BoxFit.fill),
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

  void _changeLanguage(BuildContext context, Locale newLocale) {
    Get.updateLocale(newLocale);
  }
}
