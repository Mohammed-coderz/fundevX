// import 'package:easy_localization/easy_localization.dart';
// import 'package:flutter/material.dart';
// import 'package:fundev_x/feature/auth/login/controller/login_provider.dart';
// import 'package:fundev_x/screens/register_screen.dart';
// import 'package:provider/provider.dart';
//
// import '../core/constant/pngs.dart';
// import '../core/utils/shared_preferences_helper.dart';
//
// class LoginScreen extends StatefulWidget {
//   const LoginScreen({super.key});
//
//   @override
//   State<LoginScreen> createState() => _LoginScreenState();
// }
//
// class _LoginScreenState extends State<LoginScreen> {
//   TextEditingController userName = TextEditingController();
//   TextEditingController password = TextEditingController();
//   bool isPassword = true;
//   bool isChecked = true;
//
//   @override
//   Widget build(BuildContext context) {
//     double h = MediaQuery.of(context).size.height;
//     double w = MediaQuery.of(context).size.width;
//     final login = context.watch<LoginProvider>();
//
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Login Screen"),
//         centerTitle: true,
//         backgroundColor: Colors.blue,
//         actions: [
//           IconButton(
//             onPressed: () {
//               context.setLocale(Locale("ar"));
//             },
//             icon: Icon(Icons.language),
//           ),
//         ],
//       ),
//       body: Center(
//         child: Padding(
//           padding: EdgeInsets.symmetric(horizontal: w * 0.04),
//           child: SingleChildScrollView(
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Image.asset(
//                   Pngs.logo,
//                   width: w * 0.8,
//                   height: h * 0.3,
//                   fit: BoxFit.fill,
//                 ),
//                 SizedBox(height: h * 0.02),
//                 TextField(
//                   controller: userName,
//                   decoration: InputDecoration(
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(25),
//                     ),
//                     hintText: "john",
//                     hintStyle: TextStyle(color: Colors.blue),
//                     prefixIcon: Icon(Icons.person),
//                     label: Text("UserName".tr()),
//                   ),
//                 ),
//                 SizedBox(height: h * 0.02),
//                 TextField(
//                   obscureText: isPassword,
//                   controller: password,
//                   decoration: InputDecoration(
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(25),
//                     ),
//                     hintText: "Aa@12345",
//                     hintStyle: TextStyle(color: Colors.blue),
//                     prefixIcon: Icon(Icons.password),
//                     suffixIcon: IconButton(
//                       onPressed: () {
//                         setState(() {
//                           isPassword = !isPassword;
//                         });
//                       },
//                       icon: isPassword
//                           ? Icon(Icons.visibility)
//                           : Icon(Icons.visibility_off),
//                     ),
//                     label: Text("password"),
//                   ),
//                 ),
//                 SizedBox(height: h * 0.02),
//                 Row(
//                   children: [
//                     Text("Remember me"),
//                     Checkbox(
//                       checkColor: Colors.white,
//                       value: isChecked,
//                       onChanged: (bool? value) {
//                         setState(() {
//                           isChecked = value!;
//                         });
//                       },
//                     ),
//                   ],
//                 ),
//                 SizedBox(height: h * 0.02),
//                 login.isLoading
//                     ? CircularProgressIndicator()
//                     : ElevatedButton(
//                         onPressed: () async {
//                           SharedPreferencesHelper.saveBool(
//                             'IsRememberMe',
//                             isChecked,
//                           );
//                           final bool? IsRememberMe =
//                               await SharedPreferencesHelper.getBool(
//                                 'IsRememberMe',
//                               );
//                           print("IsRememberMe : $IsRememberMe");
//                           context.read<LoginProvider>().login(
//                             context: context,
//                             phone: userName.text,
//                             password: password.text,
//                           );
//                         },
//                         child: Text("Login"),
//                       ),
//                 SizedBox(height: h * 0.02),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Text("register now "),
//                     TextButton(
//                       onPressed: () {
//                         Navigator.pushReplacement(
//                           context,
//                           MaterialPageRoute(
//                             builder: (context) => RegisterScreen(),
//                           ),
//                         );
//                       },
//                       child: Text("sign up"),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
