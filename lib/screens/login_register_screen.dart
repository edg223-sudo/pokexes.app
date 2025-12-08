import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../widgets/input_field.dart';
import '../theme/app_colors.dart';

class LoginRegisterScreen extends StatefulWidget {
  const LoginRegisterScreen({super.key});

  @override
  State<LoginRegisterScreen> createState() => _LoginRegisterScreenState();
}

class _LoginRegisterScreenState extends State<LoginRegisterScreen> {
  bool isLogin = true;

  final TextEditingController nameCtrl = TextEditingController();
  final TextEditingController passCtrl = TextEditingController();
  final TextEditingController confirmCtrl = TextEditingController();
  final TextEditingController telCtrl = TextEditingController();
  final TextEditingController correoCtrl = TextEditingController();
  final TextEditingController direccionCtrl = TextEditingController();
  final TextEditingController nacimientoCtrl = TextEditingController();

  Future<void> saveUser(String user, String pass) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString("saved_user", user);
    await prefs.setString("saved_pass", pass);
  }

  Future<bool> loginLocal(String user, String pass) async {
    final prefs = await SharedPreferences.getInstance();
    final savedUser = prefs.getString("saved_user");
    final savedPass = prefs.getString("saved_pass");

    return savedUser == user && savedPass == pass;
  }

  Future<void> handleLogin() async {
    final user = nameCtrl.text.trim();
    final pass = passCtrl.text.trim();

    if (user.isEmpty || pass.isEmpty) {
      _showMsg("Completa los campos");
      return;
    }

    if (user == "admin" && pass == "12345") {
      Navigator.pushNamed(context, "/pokedex");
      return;
    }

    if (await loginLocal(user, pass)) {
      Navigator.pushNamed(context, "/pokedex");
      return;
    }

    _showMsg("Usuario o contraseña incorrectos");
  }

  Future<void> handleRegister() async {
    if (nameCtrl.text.isEmpty ||
        passCtrl.text.isEmpty ||
        confirmCtrl.text.isEmpty ||
        telCtrl.text.isEmpty ||
        correoCtrl.text.isEmpty ||
        direccionCtrl.text.isEmpty ||
        nacimientoCtrl.text.isEmpty) {
      _showMsg("Todos los campos son obligatorios");
      return;
    }

    if (passCtrl.text != confirmCtrl.text) {
      _showMsg("Las contraseñas no coinciden");
      return;
    }

    await saveUser(nameCtrl.text.trim(), passCtrl.text.trim());

    _showMsg("Registro exitoso 🎉");

    setState(() => isLogin = true);
  }

  void _showMsg(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.rojo,
      body: Stack(
        children: [
          Positioned(
            top: 15,
            left: 15,
            child: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: AppColors.blanco,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.negro, width: 3),
                ),
                child: const Icon(
                  Icons.arrow_back,
                  color: AppColors.negro,
                  size: 28,
                ),
              ),
            ),
          ),

          Column(
            children: [
              const SizedBox(height: 80),

              Center(
                child: Container(
                  width: 280,
                  height: 55,
                  decoration: BoxDecoration(
                    color: AppColors.blanco,
                    borderRadius: BorderRadius.circular(40),
                    border: Border.all(color: AppColors.negro, width: 2),
                  ),
                  child: Stack(
                    children: [
                      AnimatedAlign(
                        duration: const Duration(milliseconds: 300),
                        alignment: isLogin
                            ? Alignment.centerLeft
                            : Alignment.centerRight,
                        child: Container(
                          width: 140,
                          height: 55,
                          decoration: BoxDecoration(
                            color: AppColors.negro,
                            borderRadius: BorderRadius.circular(40),
                          ),
                          child: Center(
                            child: Text(
                              isLogin ? "LOGIN" : "REGISTRAR",
                              style: const TextStyle(
                                color: AppColors.blanco,
                                fontSize: 18,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: GestureDetector(
                              onTap: () => setState(() => isLogin = true),
                              child: Container(color: Colors.transparent),
                            ),
                          ),
                          Expanded(
                            child: GestureDetector(
                              onTap: () => setState(() => isLogin = false),
                              child: Container(color: Colors.transparent),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 30),

              Expanded(
                child: Stack(
                  alignment: Alignment.bottomCenter,
                  children: [
                    Align(
                      alignment: Alignment.topCenter,
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 35),
                        padding: const EdgeInsets.all(20),
                        height: 530,
                        decoration: BoxDecoration(
                          color: AppColors.blanco,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: AppColors.negro, width: 2),
                        ),
                        child: SingleChildScrollView(
                          child: Column(
                            children: [
                              InputField(
                                label: "NOMBRE",
                                controller: nameCtrl,
                              ),
                              InputField(
                                label: "CONTRASEÑA",
                                controller: passCtrl,
                                isPassword: true,
                              ),

                              if (!isLogin) ...[
                                InputField(
                                  label: "CONFIRMAR CONTRASEÑA",
                                  controller: confirmCtrl,
                                  isPassword: true,
                                ),
                                InputField(
                                  label: "NUMERO TEL.",
                                  controller: telCtrl,
                                ),
                                InputField(
                                  label: "CORREO",
                                  controller: correoCtrl,
                                ),
                                InputField(
                                  label: "DIRECCION",
                                  controller: direccionCtrl,
                                ),
                                InputField(
                                  label: "FECHA DE NACIMIENTO",
                                  controller: nacimientoCtrl,
                                ),
                              ],

                              const SizedBox(height: 80),
                            ],
                          ),
                        ),
                      ),
                    ),

                    Positioned(
                      bottom: 25,
                      child: GestureDetector(
                        onTap: () {
                          if (isLogin) {
                            handleLogin();
                          } else {
                            handleRegister();
                          }
                        },
                        child: Container(
                          width: 80,
                          height: 65,
                          decoration: BoxDecoration(
                            color: AppColors.negro,
                            shape: BoxShape.circle,
                            border: Border.all(color: AppColors.negro, width: 3),
                          ),
                          child: const Center(
                            child: Text(
                              "NEXT",
                              style: TextStyle(
                                color: AppColors.blanco,
                                fontSize: 18,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
        ],
      ),
    );
  }
}
