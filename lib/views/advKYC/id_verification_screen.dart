import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class IDVerificationScreen extends StatelessWidget {
  IDVerificationScreen({super.key});

  final Rx<XFile?> idFrontImage = Rx<XFile?>(null);
  final Rx<XFile?> idBackImage = Rx<XFile?>(null);
  final RxBool isUploading = false.obs;
  final ImagePicker _picker = ImagePicker();

  bool get isIDScanned => idFrontImage.value != null && idBackImage.value != null;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ID Verification'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Verify Your Identity',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'Please scan both sides of your government-issued ID',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 24),
            
            // Front ID Section
            const Text(
              'Front Side of ID',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            GestureDetector(
              onTap: () => _captureIDFront(),
              child: Container(
                height: 200,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.blue),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Obx(
                  () => idFrontImage.value != null
                      ? ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.file(
                            File(idFrontImage.value!.path),
                            fit: BoxFit.cover,
                            width: double.infinity,
                          ),
                        )
                      : const Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.camera_alt, size: 48, color: Colors.blue),
                              SizedBox(height: 8),
                              Text('Tap to scan front side', style: TextStyle(color: Colors.grey)),
                            ],
                          ),
                        ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            
            // Back ID Section
            const Text(
              'Back Side of ID',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            GestureDetector(
              onTap: () => _captureIDBack(),
              child: Container(
                height: 200,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.blue),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Obx(
                  () => idBackImage.value != null
                      ? ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.file(
                            File(idBackImage.value!.path),
                            fit: BoxFit.cover,
                            width: double.infinity,
                          ),
                        )
                      : const Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.camera_alt, size: 48, color: Colors.blue),
                              SizedBox(height: 8),
                              Text('Tap to scan back side', style: TextStyle(color: Colors.grey)),
                            ],
                          ),
                        ),
                ),
              ),
            ),
            const SizedBox(height: 32),
            
            // Continue Button
            Obx(
              () => SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: isIDScanned && !isUploading.value
                      ? () => _uploadIDVerification()
                      : null,
                  child: isUploading.value
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text('Continue', style: TextStyle(fontSize: 16)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _captureIDFront() async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.camera,
        imageQuality: 90,
        maxWidth: 1920,
        maxHeight: 1080,
      );
      
      if (image != null) {
        idFrontImage.value = image;
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to capture ID front: ${e.toString()}');
    }
  }

  Future<void> _captureIDBack() async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.camera,
        imageQuality: 90,
        maxWidth: 1920,
        maxHeight: 1080,
      );
      
      if (image != null) {
        idBackImage.value = image;
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to capture ID back: ${e.toString()}');
    }
  }

  Future<void> _uploadIDVerification() async {
    if (!isIDScanned) {
      Get.snackbar('Error', 'Please scan both sides of your ID');
      return;
    }

    isUploading.value = true;

    try {
      // Simulate API call to Didit API
      await Future.delayed(const Duration(seconds: 2));
      
      Get.snackbar('Success', 'ID verification completed');
      Get.toNamed('/passiveLivenessScreen');
    } catch (e) {
      Get.snackbar('Error', 'ID verification failed: ${e.toString()}');
    } finally {
      isUploading.value = false;
    }
  }
}
