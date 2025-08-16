// import 'package:flutter/material.dart';
// import 'package:camera/camera.dart';
// import 'package:path/path.dart' as path;
// import 'package:path_provider/path_provider.dart';
// import 'dart:io';

// class IdCaptureScreen extends StatefulWidget {
//   final String title;
//   final String instructions;

//   const IdCaptureScreen({
//     Key? key,
//     required this.title,
//     required this.instructions,
//   }) : super(key: key);

//   @override
//   State<IdCaptureScreen> createState() => _IdCaptureScreenState();
// }

// class _IdCaptureScreenState extends State<IdCaptureScreen> {
//   CameraController? controller;
//   bool isReady = false;
//   bool isCapturing = false;
//   late List<CameraDescription> cameras;

//   @override
//   void initState() {
//     super.initState();
//     _initializeCamera();
//   }

//   Future<void> _initializeCamera() async {
//     try {
//       cameras = await availableCameras();
//       if (cameras.isNotEmpty) {
//         controller = CameraController(
//           cameras[0],
//           ResolutionPreset.high,
//           enableAudio: false,
//         );
        
//         await controller!.initialize();
        
//         if (mounted) {
//           setState(() {
//             isReady = true;
//           });
//         }
//       }
//     } catch (e) {
//       print('Error initializing camera: $e');
//     }
//   }

//   @override
//   void dispose() {
//     controller?.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.black,
//       appBar: AppBar(
//         title: Text(widget.title),
//         backgroundColor: Colors.black,
//         iconTheme: IconThemeData(color: Colors.white),
//       ),
//       body: Stack(
//         children: [
//           if (isReady && controller != null)
//             Positioned.fill(
//               child: CameraPreview(controller!),
//             ),
          
//           // Rectangle overlay for ID positioning
//           if (isReady)
//             Positioned.fill(
//               child: CustomPaint(
//                 painter: IdOverlayPainter(),
//               ),
//             ),
          
//           // Instructions
//           Positioned(
//             top: 50,
//             left: 20,
//             right: 20,
//             child: Container(
//               padding: EdgeInsets.all(16),
//               decoration: BoxDecoration(
//                 color: Colors.black.withOpacity(0.7),
//                 borderRadius: BorderRadius.circular(8),
//               ),
//               child: Text(
//                 widget.instructions,
//                 style: TextStyle(
//                   color: Colors.white,
//                   fontSize: 16,
//                   fontWeight: FontWeight.w500,
//                 ),
//                 textAlign: TextAlign.center,
//               ),
//             ),
//           ),
          
//           // Capture button
//           Positioned(
//             bottom: 50,
//             left: 0,
//             right: 0,
//             child: Center(
//               child: GestureDetector(
//                 onTap: isCapturing ? null : _captureImage,
//                 child: Container(
//                   width: 80,
//                   height: 80,
//                   decoration: BoxDecoration(
//                     shape: BoxShape.circle,
//                     color: isCapturing ? Colors.grey : Colors.white,
//                     border: Border.all(color: Colors.white, width: 4),
//                   ),
//                   child: isCapturing
//                       ? Center(
//                           child: CircularProgressIndicator(
//                             color: Colors.black,
//                           ),
//                         )
//                       : Icon(
//                           Icons.camera_alt,
//                           size: 40,
//                           color: Colors.black,
//                         ),
//                 ),
//               ),
//             ),
//           ),
          
//           if (!isReady)
//             Center(
//               child: CircularProgressIndicator(
//                 color: Colors.white,
//               ),
//             ),
//         ],
//       ),
//     );
//   }

//   Future<void> _captureImage() async {
//     if (controller == null || !controller!.value.isInitialized || isCapturing) {
//       return;
//     }

//     setState(() {
//       isCapturing = true;
//     });

//     try {
//       final Directory appDir = await getTemporaryDirectory();
//       final String filePath = path.join(
//         appDir.path,
//         'id_${DateTime.now().millisecondsSinceEpoch}.jpg',
//       );

//       final XFile image = await controller!.takePicture();
//       final File savedImage = File(filePath);
//       await image.saveTo(filePath);

//       Navigator.pop(context, savedImage);
//     } catch (e) {
//       print('Error capturing image: $e');
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Failed to capture image: $e')),
//       );
//     } finally {
//       setState(() {
//         isCapturing = false;
//       });
//     }
//   }
// }

// // Custom painter for ID card overlay
// class IdOverlayPainter extends CustomPainter {
//   @override
//   void paint(Canvas canvas, Size size) {
//     final paint = Paint()
//       ..color = Colors.black.withOpacity(0.5)
//       ..style = PaintingStyle.fill;

//     final borderPaint = Paint()
//       ..color = Colors.white
//       ..style = PaintingStyle.stroke
//       ..strokeWidth = 2;

//     // Calculate rectangle for ID card positioning (credit card aspect ratio)
//     final double cardWidth = size.width * 0.85;
//     final double cardHeight = cardWidth * 0.63; // Credit card aspect ratio
//     final double left = (size.width - cardWidth) / 2;
//     final double top = (size.height - cardHeight) / 2;

//     final idRect = Rect.fromLTWH(left, top, cardWidth, cardHeight);

//     // Draw dark overlay
//     canvas.drawPath(
//       Path()
//         ..addRect(Rect.fromLTWH(0, 0, size.width, size.height))
//         ..addRRect(RRect.fromRectAndRadius(idRect, Radius.circular(12)))
//         ..fillType = PathFillType.evenOdd,
//       paint,
//     );

//     // Draw border around ID area
//     canvas.drawRRect(
//       RRect.fromRectAndRadius(idRect, Radius.circular(12)),
//       borderPaint,
//     );

//     // Draw corner guides
//     final cornerLength = 20.0;
//     final cornerPaint = Paint()
//       ..color = Colors.white
//       ..style = PaintingStyle.stroke
//       ..strokeWidth = 3;

//     // Top-left corner
//     canvas.drawLine(
//       Offset(left, top + cornerLength),
//       Offset(left, top),
//       cornerPaint,
//     );
//     canvas.drawLine(
//       Offset(left, top),
//       Offset(left + cornerLength, top),
//       cornerPaint,
//     );

//     // Top-right corner
//     canvas.drawLine(
//       Offset(left + cardWidth - cornerLength, top),
//       Offset(left + cardWidth, top),
//       cornerPaint,
//     );
//     canvas.drawLine(
//       Offset(left + cardWidth, top),
//       Offset(left + cardWidth, top + cornerLength),
//       cornerPaint,
//     );

//     // Bottom-left corner
//     canvas.drawLine(
//       Offset(left, top + cardHeight - cornerLength),
//       Offset(left, top + cardHeight),
//       cornerPaint,
//     );
//     canvas.drawLine(
//       Offset(left, top + cardHeight),
//       Offset(left + cornerLength, top + cardHeight),
//       cornerPaint,
//     );

//     // Bottom-right corner
//     canvas.drawLine(
//       Offset(left + cardWidth - cornerLength, top + cardHeight),
//       Offset(left + cardWidth, top + cardHeight),
//       cornerPaint,
//     );
//     canvas.drawLine(
//       Offset(left + cardWidth, top + cardHeight - cornerLength),
//       Offset(left + cardWidth, top + cardHeight),
//       cornerPaint,
//     );
//   }

//   @override
//   bool shouldRepaint(CustomPainter oldDelegate) => false;
// }