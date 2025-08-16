
// // // liveness_detection_screen.dart
// // import 'package:flutter_liveness_detection/flutter_liveness_detection.dart';
// // import 'package:flutter_tts/flutter_tts.dart';
// // import 'dart:typed_data';

// // class LivenessDetectionScreen extends StatefulWidget {
// //   final FlutterTts flutterTts;

// //   const LivenessDetectionScreen({
// //     Key? key,
// //     required this.flutterTts,
// //   }) : super(key: key);

// //   @override
// //   State<LivenessDetectionScreen> createState() => _LivenessDetectionScreenState();
// // }

// // class _LivenessDetectionScreenState extends State<LivenessDetectionScreen> {
// //   final LivenessDetection _livenessDetection = LivenessDetection();
// //   bool isProcessing = false;
// //   String currentInstruction = "Get ready for face verification...";
// //   int currentStep = 0;
// //   List<String> instructions = [
// //     "Look straight at the camera",
// //     "Please smile",
// //     "Nod your head left",
// //     "Nod your head right",
// //     "Blink your eyes",
// //   ];

// //   @override
// //   void initState() {
// //     super.initState();
// //     _startLivenessDetection();
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       backgroundColor: Colors.black,
// //       appBar: AppBar(
// //         title: Text("Face Verification"),
// //         backgroundColor: Colors.black,
// //         iconTheme: IconThemeData(color: Colors.white),
// //       ),
// //       body: Stack(
// //         children: [
// //           // Camera preview from liveness detection package
// //           Positioned.fill(
// //             child: _buildLivenessDetectionView(),
// //           ),
          
// //           // Instruction overlay
// //           Positioned(
// //             top: 50,
// //             left: 20,
// //             right: 20,
// //             child: Container(
// //               padding: EdgeInsets.all(16),
// //               decoration: BoxDecoration(
// //                 color: Colors.black.withOpacity(0.8),
// //                 borderRadius: BorderRadius.circular(12),
// //               ),
// //               child: Column(
// //                 children: [
// //                   Text(
// //                     currentInstruction,
// //                     style: TextStyle(
// //                       color: Colors.white,
// //                       fontSize: 18,
// //                       fontWeight: FontWeight.w600,
// //                     ),
// //                     textAlign: TextAlign.center,
// //                   ),
// //                   SizedBox(height: 8),
// //                   LinearProgressIndicator(
// //                     value: (currentStep + 1) / instructions.length,
// //                     backgroundColor: Colors.grey.shade600,
// //                     valueColor: AlwaysStoppedAnimation<Color>(
// //                       CustomColor.primaryLightColor,
// //                     ),
// //                   ),
// //                   SizedBox(height: 8),
// //                   Text(
// //                     "Step ${currentStep + 1} of ${instructions.length}",
// //                     style: TextStyle(
// //                       color: Colors.grey.shade300,
// //                       fontSize: 14,
// //                     ),
// //                   ),
// //                 ],
// //               ),
// //             ),
// //           ),
          
// //           // Face guide overlay
// //           Positioned.fill(
// //             child: CustomPaint(
// //               painter: FaceOverlayPainter(),
// //             ),
// //           ),
          
// //           if (isProcessing)
// //             Center(
// //               child: Container(
// //                 padding: EdgeInsets.all(20),
// //                 decoration: BoxDecoration(
// //                   color: Colors.black.withOpacity(0.8),
// //                   borderRadius: BorderRadius.circular(12),
// //                 ),
// //                 child: Column(
// //                   mainAxisSize: MainAxisSize.min,
// //                   children: [
// //                     CircularProgressIndicator(
// //                       color: Colors.white,
// //                     ),
// //                     SizedBox(height: 16),
// //                     Text(
// //                       "Processing verification...",
// //                       style: TextStyle(
// //                         color: Colors.white,
// //                         fontSize: 16,
// //                       ),
// //                     ),
// //                   ],
// //                 ),
// //               ),
// //             ),
// //         ],
// //       ),
// //     );
// //   }

// //   Widget _buildLivenessDetectionView() {
// //     return LivenessDetectionView(
// //       config: LivenessDetectionConfig(
// //         // Configure the liveness detection settings
// //         captureAutomatically: true,
// //         faceDetectionConfidence: 0.85,
// //         livenessThreshold: 0.8,
// //       ),
// //       onLivenessDetected: _onLivenessDetected,
// //       onError: _onLivenessError,
// //     );
// //   }

// //   Future<void> _startLivenessDetection() async {
// //     setState(() {
// //       currentStep = 0;
// //       currentInstruction = instructions[0];
// //     });

// //     await widget.flutterTts.speak(currentInstruction);
    
// //     // Start the liveness detection process
// //     _performLivenessSteps();
// //   }

// //   Future<void> _performLivenessSteps() async {
// //     for (int i = 0; i < instructions.length; i++) {
// //       setState(() {
// //         currentStep = i;
// //         currentInstruction = instructions[i];
// //       });

// //       await widget.flutterTts.speak(instructions[i]);
      
// //       // Wait for user to perform the action
// //       await Future.delayed(Duration(seconds: 3));
      
// //       // Add specific detection logic for each step
// //       switch (i) {
// //         case 0: // Look straight
// //           await _detectStraightLook();
// //           break;
// //         case 1: // Smile
// //           await _detectSmile();
// //           break;
// //         case 2: // Nod left
// //           await _detectNodLeft();
// //           break;
// //         case 3: // Nod right
// //           await _detectNodRight();
// //           break;
// //         case 4: // Blink
// //           await _detectBlink();
// //           break;
// //       }
// //     }

// //     setState(() {
// //       isProcessing = true;
// //     });

// //     await widget.flutterTts.speak("Verification complete. Processing results...");
    
// //     // Simulate processing time
// //     await Future.delayed(Duration(seconds: 2));
    
// //     // Return successful result with captured image
// //     _completeVerification();
// //   }

// //   Future<void> _detectStraightLook() async {
// //     // Implementation for detecting straight look
// //     await Future.delayed(Duration(seconds: 2));
// //   }

// //   Future<void> _detectSmile() async {
// //     // Implementation for detecting smile
// //     await Future.delayed(Duration(seconds: 2));
// //   }

// //   Future<void> _detectNodLeft() async {
// //     // Implementation for detecting left nod
// //     await Future.delayed(Duration(seconds: 2));
// //   }

// //   Future<void> _detectNodRight() async {
// //     // Implementation for detecting right nod
// //     await Future.delayed(Duration(seconds: 2));
// //   }

// //   Future<void> _detectBlink() async {
// //     // Implementation for detecting blink
// //     await Future.delayed(Duration(seconds: 2));
// //   }

// //   void _onLivenessDetected(LivenessDetectionResult result) {
// //     // Handle successful liveness detection
// //     if (result.isLive) {
// //       _completeVerification();
// //     }
// //   }

// //   void _onLivenessError(String error) {
// //     // Handle liveness detection error
// //     ScaffoldMessenger.of(context).showSnackBar(
// //       SnackBar(content: Text('Liveness detection error: $error')),
// //     );
// //     Navigator.pop(context);
// //   }

// //   void _completeVerification() async {
// //     // Simulate capturing the final face photo
// //     Uint8List facePhotoBytes = Uint8List.fromList([1, 2, 3]); // Placeholder
    
// //     Navigator.pop(context, {
// //       'success': true,
// //       'face_photo': facePhotoBytes,
// //       'verification_score': 0.95,
// //     });
// //   }
// // }

// // // Face overlay painter for guidance
// // class FaceOverlayPainter extends CustomPainter {
// //   @override
// //   void paint(Canvas canvas, Size size) {
// //     final paint = Paint()
// //       ..color = Colors.black.withOpacity(0.5)
// //       ..style = PaintingStyle.fill;

// //     final borderPaint = Paint()
// //       ..color = Colors.white
// //       ..style = PaintingStyle.stroke
// //       ..strokeWidth = 3;

// //     // Calculate oval for face positioning
// //     final double ovalWidth = size.width * 0.7;
// //     final double ovalHeight = ovalWidth * 1.3;
// //     final double left = (size.width - ovalWidth) / 2;
// //     final double top = (size.height - ovalHeight) / 2;

// //     final faceOval = Rect.fromLTWH(left, top, ovalWidth, ovalHeight);

// //     // Draw dark overlay
// //     canvas.drawPath(
// //       Path()
// //         ..addRect(Rect.fromLTWH(0, 0, size.width, size.height))
// //         ..addOval(faceOval)
// //         ..fillType = PathFillType.evenOdd,
// //       paint,
// //     );

// //     // Draw border around face area
// //     canvas.drawOval(faceOval, borderPaint);
// //   }

// //   @override
// //   bool shouldRepaint(CustomPainter oldDelegate) => false;
// // }

// // // updated_kyc_controller.dart - Additional methods for the controller
// // class UpdateKycController extends GetxController {
// //   // ... existing properties ...
  
// //   // New properties for multi-step KYC
// //   var personalDetailsFields = <Widget>[].obs;
// //   var currentStep = 0.obs;
  
// //   @override
// //   void onInit() {
// //     super.onInit();
// //     _initializePersonalDetailsFields();
// //   }

// //   void _initializePersonalDetailsFields() {
// //     // Initialize all personal detail fields except ID-related ones
// //     personalDetailsFields.assignAll([
// //       // Add your existing personal detail widgets here
// //       // Exclude ID number and ID type fields - those will be in step 2
// //     ]);
// //   }

// //   Future<bool> submitIdDetails(Map<String, dynamic> formData) async {
// //     try {
// //       // Replace with your actual API endpoint
// //       final response = await ApiMethod(isBasic: false).post(
// //         '${ApiEndpoint.baseUrl}api/user/kyc/id-verification',
// //         formData,
// //         code: 200,
// //         showResult: true,
// //         duration: 30,
// //       );

// //       if (response != null) {
// //         return true;
// //       }
// //       return false;
// //     } catch (e) {
// //       print('Error submitting ID details: $e');
// //       return false;
// //     }
// //   }

// //   Future<bool> submitPassiveLiveness(Uint8List facePhoto) async {
// //     try {
// //       Map<String, dynamic> body = {
// //         'face_photo': facePhoto,
// //       };

// //       final response = await ApiMethod(isBasic: false).post(
// //         '${ApiEndpoint.baseUrl}api/user/kyc/passive-liveness',
// //         body,
// //         code: 200,
// //         showResult: true,
// //         duration: 30,
// //       );

// //       if (response != null) {
// //         return true;
// //       }
// //       return false;
// //     } catch (e) {
// //       print('Error submitting passive liveness: $e');
// //       return false;
// //     }
// //   }

// //   void resetKycProcess() {
// //     currentStep.value = 0;
// //     isUpdateLoading.value = false;
// //     // Reset any other necessary properties
// //   }
// // }






































































// // liveness_detection_screen.dart
// import 'package:flutter/material.dart';
// import 'package:flutter_liveness_detection_randomized_plugin/flutter_liveness_detection_randomized_plugin.dart';
// import 'package:flutter_tts/flutter_tts.dart';
// import 'dart:typed_data';

// class LivenessDetectionScreen extends StatefulWidget {
//   final FlutterTts flutterTts;

//   const LivenessDetectionScreen({
//     Key? key,
//     required this.flutterTts,
//   }) : super(key: key);

//   @override
//   State<LivenessDetectionScreen> createState() => _LivenessDetectionScreenState();
// }

// class _LivenessDetectionScreenState extends State<LivenessDetectionScreen> {
//   bool isProcessing = false;
//   String currentInstruction = "Get ready for face verification...";
//   int currentStep = 0;
//   List<String> instructions = [];
//   List<LivenessDetectionStepType> detectionSteps = [];

//   @override
//   void initState() {
//     super.initState();
//     _initializeDetectionSteps();
//     _startLivenessDetection();
//   }

//   void _initializeDetectionSteps() {
//     // The plugin will randomize these steps internally
//     detectionSteps = [
//       LivenessDetectionStepType.lookStraight,
//       LivenessDetectionStepType.turnLeft,
//       LivenessDetectionStepType.turnRight,
//       LivenessDetectionStepType.smile,
//       LivenessDetectionStepType.blink,
//     ];

//     instructions = [
//       "Look straight at the camera",
//       "Turn your head left",
//       "Turn your head right", 
//       "Please smile",
//       "Blink your eyes",
//     ];
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.black,
//       appBar: AppBar(
//         title: Text("Face Verification"),
//         backgroundColor: Colors.black,
//         iconTheme: IconThemeData(color: Colors.white),
//       ),
//       body: Stack(
//         children: [
//           // Camera preview from liveness detection package
//           Positioned.fill(
//             child: _buildLivenessDetectionView(),
//           ),
          
//           // Instruction overlay
//           Positioned(
//             top: 50,
//             left: 20,
//             right: 20,
//             child: Container(
//               padding: EdgeInsets.all(16),
//               decoration: BoxDecoration(
//                 color: Colors.black.withOpacity(0.8),
//                 borderRadius: BorderRadius.circular(12),
//               ),
//               child: Column(
//                 children: [
//                   Text(
//                     currentInstruction,
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontSize: 18,
//                       fontWeight: FontWeight.w600,
//                     ),
//                     textAlign: TextAlign.center,
//                   ),
//                   SizedBox(height: 8),
//                   LinearProgressIndicator(
//                     value: instructions.isNotEmpty ? (currentStep + 1) / instructions.length : 0.0,
//                     backgroundColor: Colors.grey.shade600,
//                     valueColor: AlwaysStoppedAnimation<Color>(
//                       Colors.blue, // Replace with CustomColor.primaryLightColor if available
//                     ),
//                   ),
//                   SizedBox(height: 8),
//                   Text(
//                     instructions.isNotEmpty ? "Step ${currentStep + 1} of ${instructions.length}" : "Preparing...",
//                     style: TextStyle(
//                       color: Colors.grey.shade300,
//                       fontSize: 14,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
          
//           // Face guide overlay
//           Positioned.fill(
//             child: CustomPaint(
//               painter: FaceOverlayPainter(),
//             ),
//           ),
          
//           if (isProcessing)
//             Center(
//               child: Container(
//                 padding: EdgeInsets.all(20),
//                 decoration: BoxDecoration(
//                   color: Colors.black.withOpacity(0.8),
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 child: Column(
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     CircularProgressIndicator(
//                       color: Colors.white,
//                     ),
//                     SizedBox(height: 16),
//                     Text(
//                       "Processing verification...",
//                       style: TextStyle(
//                         color: Colors.white,
//                         fontSize: 16,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//         ],
//       ),
//     );
//   }

//   Widget _buildLivenessDetectionView() {
//     return LivenessDetectionRandomizedView(
//       config: LivenessDetectionRandomizedConfig(
//         // Configure the liveness detection settings
//         autoCapture: true,
//         faceDetectionThreshold: 0.85,
//         livenessThreshold: 0.8,
//         instructionDisplayDuration: 3, // seconds
//         captureTimeout: 30, // seconds
//         enableRandomization: true,
//         steps: detectionSteps,
//       ),
//       onStepChanged: _onStepChanged,
//       onLivenessResult: _onLivenessResult,
//       onError: _onLivenessError,
//       onInstructionChanged: _onInstructionChanged,
//     );
//   }

//   Future<void> _startLivenessDetection() async {
//     setState(() {
//       currentStep = 0;
//       currentInstruction = "Get ready for face verification...";
//       isProcessing = false;
//     });

//     await widget.flutterTts.speak(currentInstruction);
//   }

//   void _onStepChanged(int stepIndex, LivenessDetectionStepType stepType) {
//     setState(() {
//       currentStep = stepIndex;
//     });

//     // Map step type to instruction
//     String instruction = _getInstructionForStep(stepType);
//     setState(() {
//       currentInstruction = instruction;
//     });

//     // Speak the instruction
//     widget.flutterTts.speak(instruction);
//   }

//   void _onInstructionChanged(String instruction) {
//     setState(() {
//       currentInstruction = instruction;
//     });
    
//     // Speak the new instruction
//     widget.flutterTts.speak(instruction);
//   }

//   String _getInstructionForStep(LivenessDetectionStepType stepType) {
//     switch (stepType) {
//       case LivenessDetectionStepType.lookStraight:
//         return "Look straight at the camera";
//       case LivenessDetectionStepType.turnLeft:
//         return "Turn your head left";
//       case LivenessDetectionStepType.turnRight:
//         return "Turn your head right";
//       case LivenessDetectionStepType.smile:
//         return "Please smile";
//       case LivenessDetectionStepType.blink:
//         return "Blink your eyes";
//       case LivenessDetectionStepType.openMouth:
//         return "Open your mouth";
//       case LivenessDetectionStepType.raiseBrow:
//         return "Raise your eyebrows";
//       default:
//         return "Follow the instruction";
//     }
//   }

//   void _onLivenessResult(LivenessDetectionRandomizedResult result) {
//     setState(() {
//       isProcessing = true;
//     });

//     widget.flutterTts.speak("Verification complete. Processing results...");

//     if (result.isLive) {
//       // Successful liveness detection
//       _completeVerification(result);
//     } else {
//       // Failed liveness detection
//       _onLivenessError("Liveness verification failed. Please try again.");
//     }
//   }

//   void _onLivenessError(String error) {
//     // Handle liveness detection error
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Text('Liveness detection error: $error'),
//         backgroundColor: Colors.red,
//       ),
//     );
//     Navigator.pop(context, {'success': false, 'error': error});
//   }

//   void _completeVerification(LivenessDetectionRandomizedResult result) async {
//     // Process the result
//     await Future.delayed(Duration(seconds: 2));
    
//     Navigator.pop(context, {
//       'success': true,
//       'face_photo': result.capturedImage,
//       'verification_score': result.confidenceScore,
//       'steps_completed': result.stepsCompleted,
//       'detection_time': result.detectionTime,
//     });
//   }
// }

// // Face overlay painter for guidance
// class FaceOverlayPainter extends CustomPainter {
//   @override
//   void paint(Canvas canvas, Size size) {
//     final paint = Paint()
//       ..color = Colors.black.withOpacity(0.5)
//       ..style = PaintingStyle.fill;

//     final borderPaint = Paint()
//       ..color = Colors.white
//       ..style = PaintingStyle.stroke
//       ..strokeWidth = 3;

//     // Calculate oval for face positioning
//     final double ovalWidth = size.width * 0.7;
//     final double ovalHeight = ovalWidth * 1.3;
//     final double left = (size.width - ovalWidth) / 2;
//     final double top = (size.height - ovalHeight) / 2;

//     final faceOval = Rect.fromLTWH(left, top, ovalWidth, ovalHeight);

//     // Draw dark overlay
//     canvas.drawPath(
//       Path()
//         ..addRect(Rect.fromLTWH(0, 0, size.width, size.height))
//         ..addOval(faceOval)
//         ..fillType = PathFillType.evenOdd,
//       paint,
//     );

//     // Draw border around face area
//     canvas.drawOval(faceOval, borderPaint);
//   }

//   @override
//   bool shouldRepaint(CustomPainter oldDelegate) => false;
// }

// // updated_kyc_controller.dart - Additional methods for the controller
// class UpdateKycController extends GetxController {
//   // ... existing properties ...
  
//   // New properties for multi-step KYC
//   var personalDetailsFields = <Widget>[].obs;
//   var currentStep = 0.obs;
  
//   @override
//   void onInit() {
//     super.onInit();
//     _initializePersonalDetailsFields();
//   }

//   void _initializePersonalDetailsFields() {
//     // Initialize all personal detail fields except ID-related ones
//     personalDetailsFields.assignAll([
//       // Add your existing personal detail widgets here
//       // Exclude ID number and ID type fields - those will be in step 2
//     ]);
//   }

//   Future<bool> submitIdDetails(Map<String, dynamic> formData) async {
//     try {
//       // Replace with your actual API endpoint
//       final response = await ApiMethod(isBasic: false).post(
//         '${ApiEndpoint.baseUrl}api/user/kyc/id-verification',
//         formData,
//         code: 200,
//         showResult: true,
//         duration: 30,
//       );

//       if (response != null) {
//         return true;
//       }
//       return false;
//     } catch (e) {
//       print('Error submitting ID details: $e');
//       return false;
//     }
//   }

//   Future<bool> submitPassiveLiveness(Uint8List facePhoto) async {
//     try {
//       Map<String, dynamic> body = {
//         'face_photo': facePhoto,
//       };

//       final response = await ApiMethod(isBasic: false).post(
//         '${ApiEndpoint.baseUrl}api/user/kyc/passive-liveness',
//         body,
//         code: 200,
//         showResult: true,
//         duration: 30,
//       );

//       if (response != null) {
//         return true;
//       }
//       return false;
//     } catch (e) {
//       print('Error submitting passive liveness: $e');
//       return false;
//     }
//   }

//   void resetKycProcess() {
//     currentStep.value = 0;
//     isUpdateLoading.value = false;
//     // Reset any other necessary properties
//   }
// }
