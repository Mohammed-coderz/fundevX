// import 'dart:convert';
//
// import 'package:flutter/material.dart';
// import 'package:fundev_x/core/constant/api_const.dart';
// import 'package:fundev_x/screens/login_screen.dart';
// import 'package:http/http.dart' as http;
//
// class RegisterScreen extends StatefulWidget {
//   const RegisterScreen({super.key});
//
//   @override
//   State<RegisterScreen> createState() => _RegisterScreenState();
// }
//
// class _RegisterScreenState extends State<RegisterScreen> {
//   final TextEditingController userNameController = TextEditingController();
//   final TextEditingController emailController = TextEditingController();
//   final TextEditingController phoneController = TextEditingController();
//   final TextEditingController passwordController = TextEditingController();
//   final url = Uri.parse(ApiConst.register);
//   bool isLoading = true;
//
//   Future register() async {
//     setState(() {
//       isLoading = true;
//     });
//     try {
//       final response = await http.post(
//         url,
//         body: jsonEncode({
//           "username": userNameController.text,
//           "email": emailController.text,
//           "phone": phoneController.text,
//           "password": passwordController.text,
//         }),
//       );
//       final data = jsonDecode(response.body);
//       print(data);
//       if(response.statusCode == 201){
//         ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("success")));
//         Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => LoginScreen(),));
//       }else if(response.statusCode == 409){
//         ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("conflict")));
//       }else if(response.statusCode == 400){
//         ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("bad req")));
//       }else if(response.statusCode == 500){
//         ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("something went wrong")));
//       }
//     } catch (error) {
//       print("Exception $error");
//     } finally {
//       setState(() {
//         isLoading = false;
//       });
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     double h = MediaQuery.of(context).size.height;
//     double w = MediaQuery.of(context).size.width;
//
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Register Screen"),
//         centerTitle: true,
//         backgroundColor: Colors.blue,
//         actions: const [Icon(Icons.language)],
//       ),
//
//       body: Center(
//         child: Padding(
//           padding: EdgeInsets.symmetric(horizontal: w * 0.04),
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               /// username
//               TextField(
//                 controller: userNameController,
//                 decoration: InputDecoration(
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(25),
//                   ),
//                   hintText: "m7md",
//                   hintStyle: const TextStyle(color: Colors.blue),
//                   prefixIcon: const Icon(Icons.person),
//                   label: const Text("Username"),
//                 ),
//               ),
//
//               SizedBox(height: h * 0.02),
//
//               /// email
//               TextField(
//                 controller: emailController,
//                 decoration: InputDecoration(
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(25),
//                   ),
//                   hintText: "m7md@example.com",
//                   hintStyle: const TextStyle(color: Colors.blue),
//                   prefixIcon: const Icon(Icons.email),
//                   label: const Text("Email"),
//                 ),
//               ),
//
//               SizedBox(height: h * 0.02),
//
//               /// phone
//               TextField(
//                 controller: phoneController,
//                 keyboardType: TextInputType.phone,
//                 decoration: InputDecoration(
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(25),
//                   ),
//                   hintText: "0790000000",
//                   hintStyle: const TextStyle(color: Colors.blue),
//                   prefixIcon: const Icon(Icons.phone),
//                   label: const Text("Phone"),
//                 ),
//               ),
//
//               SizedBox(height: h * 0.02),
//
//               /// password
//               TextField(
//                 controller: passwordController,
//                 obscureText: true,
//                 decoration: InputDecoration(
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(25),
//                   ),
//                   hintText: "********",
//                   hintStyle: const TextStyle(color: Colors.blue),
//                   prefixIcon: const Icon(Icons.lock),
//                   label: const Text("Password"),
//                 ),
//               ),
//
//               SizedBox(height: h * 0.02),
//
//               ElevatedButton(
//                 onPressed: () {
//                   // register();
//
//                   // final data = {
//                   //   "username": userNameController.text,
//                   //   "email": emailController.text,
//                   //   "phone": phoneController.text,
//                   //   "password": passwordController.text,
//                   // };
//                   // print(data);
//                 },
//                 child: const Text("Register Now"),
//               ),
//
//               SizedBox(height: h * 0.02),
//
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   const Text("Already have an account ? "),
//                   TextButton(
//                     onPressed: () {
//                       Navigator.pushReplacement(
//                         context,
//                         MaterialPageRoute(
//                           builder: (context) => const LoginScreen(),
//                         ),
//                       );
//                     },
//                     child: const Text("Login"),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
