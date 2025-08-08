// import 'package:flutter/material.dart';
// import 'package:qrpay/utils/custom_color.dart';
// import 'package:qrpay/views/categories/cryptoCustody/conversion/cryptoConversion.dart';

// class ConversionFAB extends StatefulWidget {
//   const ConversionFAB({Key? key}) : super(key: key);

//   @override
//   State<ConversionFAB> createState() => _ConversionFABState();
// }

// class _ConversionFABState extends State<ConversionFAB>
//     with SingleTickerProviderStateMixin {
//   late AnimationController _animationController;
//   late Animation<double> _scaleAnimation;
//   late Animation<double> _rotationAnimation;

//   @override
//   void initState() {
//     super.initState();
//     _animationController = AnimationController(
//       duration: const Duration(milliseconds: 300),
//       vsync: this,
//     );

//     _scaleAnimation = Tween<double>(
//       begin: 1.0,
//       end: 1.1,
//     ).animate(CurvedAnimation(
//       parent: _animationController,
//       curve: Curves.easeInOut,
//     ));

//     _rotationAnimation = Tween<double>(
//       begin: 0.0,
//       end: 0.1,
//     ).animate(CurvedAnimation(
//       parent: _animationController,
//       curve: Curves.easeInOut,
//     ));
//   }

//   @override
//   void dispose() {
//     _animationController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    
//     return AnimatedBuilder(
//       animation: _animationController,
//       builder: (context, child) {
//         return Transform.scale(
//           scale: _scaleAnimation.value,
//           child: Transform.rotate(
//             angle: _rotationAnimation.value,
//             child: Container(
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(16),
//                 boxShadow: [
//                   BoxShadow(
//                     color: CustomColor.primaryLightColor.withOpacity(0.3),
//                     blurRadius: 12,
//                     spreadRadius: 2,
//                     offset: const Offset(0, 6),
//                   ),
//                 ],
//               ),
//               child: FloatingActionButton.extended(
//                 onPressed: () {
//                   _animationController.forward().then((_) {
//                     _animationController.reverse();
//                   });
                  
//                   Navigator.push(
//                     context,
//                     PageRouteBuilder(
//                       pageBuilder: (context, animation, secondaryAnimation) =>
//                           const CryptoConversionScreen(),
//                       transitionsBuilder: (context, animation, secondaryAnimation, child) {
//                         return SlideTransition(
//                           position: Tween<Offset>(
//                             begin: const Offset(0, 1),
//                             end: Offset.zero,
//                           ).animate(CurvedAnimation(
//                             parent: animation,
//                             curve: Curves.easeOutCubic,
//                           )),
//                           child: child,
//                         );
//                       },
//                       transitionDuration: const Duration(milliseconds: 400),
//                     ),
//                   );
//                 },
//                 backgroundColor: CustomColor.primaryLightColor,
//                 foregroundColor: Colors.white,
//                 elevation: 0,
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(16),
//                 ),
//                 icon: const Icon(
//                   Icons.swap_horiz_rounded,
//                   size: 24,
//                 ),
//                 label: Text(
//                   'Convertttt',
//                   style: TextStyle(
//                     fontWeight: FontWeight.w600,
//                     fontSize: 16,
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         );
//       },
//     );
//   }
// }

