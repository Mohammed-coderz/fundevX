// import 'package:flutter/material.dart';
// import 'package:fundev_x/core/constant/pngs.dart';
// import 'package:fundev_x/core/utils/shared_preferences_helper.dart';
// import 'package:fundev_x/screens/login_screen.dart';
// import 'package:fundev_x/screens/my_home_page.dart';
//
// class SplashScreen extends StatefulWidget {
//   const SplashScreen({super.key});
//
//   @override
//   State<SplashScreen> createState() => _SplashScreenState();
// }
//
// class _SplashScreenState extends State<SplashScreen> {
//   @override
//   void initState() {
//     super.initState();
//     goTo();
//   }
//
//   Future<void> goTo() async {
//     final bool isRememberMe =
//         await SharedPreferencesHelper.getBool("IsRememberMe") ?? false;
//     print("isRememberMe : $isRememberMe");
//     Future.delayed(Duration(seconds: 3), () {
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(
//           builder: (context) => isRememberMe ? MyHomePage() : LoginScreen(),
//         ),
//       );
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Center(
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [Image.asset(Pngs.logo), CircularProgressIndicator()],
//       ),
//     );
//   }
// }
