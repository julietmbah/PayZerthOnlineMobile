// import 'package:device_preview/device_preview.dart';
// import 'package:flutter/material.dart';
// import 'package:get/route_manager.dart';
// import 'package:zeth/crypto_currency/Routes/app_route.dart';
// import 'package:zeth/crypto_currency/Routes/routepages.dart';
// import 'package:zeth/crypto_currency/constants/colors.dart';
// import 'package:zeth/crypto_currency/views/send/Sendcryptoscreen.dart';
// import 'package:zeth/crypto_currency/views/deposit/addcryptoscreen.dart';
// import 'package:zeth/crypto_currency/views/assetscreen.dart';
// import 'package:zeth/crypto_currency/views/homescreen.dart';

// void main() {
//   runApp(DevicePreview(builder: (context) => MyApp()));
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   // This widget is the root of your application.
//   @override
//   Widget build(BuildContext context) {
//     return GetMaterialApp(
//       title: 'Flutter Demo',
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData(
//         // This is the theme of your application.
//         //
//         // TRY THIS: Try running your application with "flutter run". You'll see
//         // the application has a purple toolbar. Then, without quitting the app,
//         // try changing the seedColor in the colorScheme below to Colors.green
//         // and then invoke "hot reload" (save your changes or press the "hot
//         // reload" button in a Flutter-supported IDE, or press "r" if you used
//         // the command line to start the app).
//         //
//         // Notice that the counter didn't reset back to zero; the application
//         // state is not lost during the reload. To reset the state, use hot
//         // restart instead.
//         //
//         // This works for code too, not just values: Most code changes can be
//         // tested with just a hot reload.
//         colorScheme: ColorScheme.fromSeed(seedColor: Appcolor.mainappcolor),
//       ),
//       getPages: Apppages.routes,
//       initialRoute: Routes.home,
//     );
//   }
// }
