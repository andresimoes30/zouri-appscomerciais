import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../components/auth_form.dart';

class AuthScreen extends StatelessWidget {
  const AuthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color.fromARGB(255, 228, 179, 106),
                  Color.fromARGB(255, 236, 148, 16)
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          SingleChildScrollView(
            child: SizedBox(
              width: double.infinity,
              height: MediaQuery.of(context).size.height,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    margin: const EdgeInsets.only(bottom: 20),
                    child: Text(
                      'Login'.tr,
                      style: const TextStyle(
                        fontSize: 35,
                        fontFamily: 'Raleway',
                        color: Colors.white,
                      ),
                    ),
                  ),
                  const AuthForm(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
