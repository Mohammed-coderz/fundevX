// import 'package:flutter/material.dart';
// import 'package:fundev_x/screens/login_screen.dart';
//
// class RegisterScreen extends StatefulWidget {
//   const RegisterScreen({super.key});
//
//   @override
//   State<RegisterScreen> createState() => _RegisterScreenState();
// }
//
// class _RegisterScreenState extends State<RegisterScreen> {
//   TextEditingController userName = TextEditingController();
//   TextEditingController email = TextEditingController();
//   TextEditingController password = TextEditingController();
//   TextEditingController confirmPassword = TextEditingController();
//
//   @override
//   Widget build(BuildContext context) {
//     double h = MediaQuery.of(context).size.height;
//     double w = MediaQuery.of(context).size.width;
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("register Screen"),
//         centerTitle: true,
//         backgroundColor: Colors.blue,
//         actions: [Icon(Icons.language)],
//       ),
//       body: Center(
//         child: Padding(
//           padding: EdgeInsets.symmetric(horizontal: w * 0.04),
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               TextField(
//                 controller: userName,
//                 decoration: InputDecoration(
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(25),
//                   ),
//                   hintText: "john",
//                   hintStyle: TextStyle(color: Colors.blue),
//                   prefixIcon: Icon(Icons.person),
//                   label: Text("user name"),
//                 ),
//               ),
//               SizedBox(height: h * 0.02),
//               TextField(
//                 controller: email,
//                 decoration: InputDecoration(
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(25),
//                   ),
//                   hintText: "john@gmail.com",
//                   hintStyle: TextStyle(color: Colors.blue),
//                   prefixIcon: Icon(Icons.email),
//                   label: Text("email"),
//                 ),
//               ),
//               SizedBox(height: h * 0.02),
//               TextField(
//                 controller: password,
//                 decoration: InputDecoration(
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(25),
//                   ),
//                   hintText: "Aa@12345",
//                   hintStyle: TextStyle(color: Colors.blue),
//                   prefixIcon: Icon(Icons.password),
//                   label: Text("Password"),
//                 ),
//               ),
//               SizedBox(height: h * 0.02),
//               TextField(
//                 controller: confirmPassword,
//                 decoration: InputDecoration(
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(25),
//                   ),
//                   hintText: "Aa@12345",
//                   hintStyle: TextStyle(color: Colors.blue),
//                   prefixIcon: Icon(Icons.password),
//                   label: Text("Confirm Password"),
//                 ),
//               ),
//               SizedBox(height: h * 0.02),
//               ElevatedButton(
//                 onPressed: () {
//                   print("userName : ${userName.text}");
//                   print("password : ${password.text}");
//                 },
//                 child: Text("register now"),
//               ),
//               SizedBox(height: h * 0.02),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Text("already have an account ? "),
//                   TextButton(
//                     onPressed: () {
//                       Navigator.pushReplacement(
//                         context,
//                         MaterialPageRoute(builder: (context) => LoginScreen()),
//                       );
//                     },
//                     child: Text("Login"),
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
