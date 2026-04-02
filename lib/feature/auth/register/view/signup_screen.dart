import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../login/view/login_screen.dart';
import '../controller/signup_provider.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final TextEditingController userNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    double h = MediaQuery.of(context).size.height;
    double w = MediaQuery.of(context).size.width;
    final signup = context.watch<SignupProvider>();
    return Scaffold(
      appBar: AppBar(
        title: const Text("signup Screen"),
        centerTitle: true,
        backgroundColor: Colors.blue,
        actions: const [Icon(Icons.language)],
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: w * 0.04),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextField(
                controller: userNameController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                  hintText: "m7md",
                  hintStyle: const TextStyle(color: Colors.blue),
                  prefixIcon: const Icon(Icons.person),
                  label: const Text("Username"),
                ),
              ),

              SizedBox(height: h * 0.02),

              /// email
              TextField(
                controller: emailController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                  hintText: "m7md@example.com",
                  hintStyle: const TextStyle(color: Colors.blue),
                  prefixIcon: const Icon(Icons.email),
                  label: const Text("Email"),
                ),
              ),

              SizedBox(height: h * 0.02),

              /// phone
              TextField(
                controller: phoneController,
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                  hintText: "0790000000",
                  hintStyle: const TextStyle(color: Colors.blue),
                  prefixIcon: const Icon(Icons.phone),
                  label: const Text("Phone"),
                ),
              ),

              SizedBox(height: h * 0.02),

              /// password
              TextField(
                controller: passwordController,
                obscureText: true,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                  hintText: "********",
                  hintStyle: const TextStyle(color: Colors.blue),
                  prefixIcon: const Icon(Icons.lock),
                  label: const Text("Password"),
                ),
              ),

              SizedBox(height: h * 0.02),

              signup.isLoading
                  ? CircularProgressIndicator()
                  : ElevatedButton(
                      onPressed: () {
                        context.read<SignupProvider>().signup(
                          context: context,
                          username: userNameController.text,
                          email: emailController.text,
                          phone: phoneController.text,
                          password: passwordController.text,
                        );
                      },
                      child: const Text("Register Now"),
                    ),

              SizedBox(height: h * 0.02),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("Already have an account ? "),
                  TextButton(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const LoginScreen(),
                        ),
                      );
                    },
                    child: const Text("Login"),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
