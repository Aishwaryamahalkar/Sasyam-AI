import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class CropDetectionScreen extends StatefulWidget {
  const CropDetectionScreen({super.key});

  @override
  State<CropDetectionScreen> createState() => _CropDetectionScreenState();
}

class _CropDetectionScreenState extends State<CropDetectionScreen> {

  File? _image;

  final ImagePicker _picker = ImagePicker();

  String disease = "";
  String confidence = "";
  String recommendation = "";

  Future<void> pickImage(ImageSource source) async {

    final XFile? pickedFile = await _picker.pickImage(
      source: source,
    );

    if (pickedFile != null) {
      setState(() {
        _image = File(pickedFile.path);

        disease = "";
        confidence = "";
        recommendation = "";
      });
    }
  }

  void detectDisease() {

    if (_image == null) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please select an image first."),
        ),
      );

      return;
    }

    setState(() {

      disease = "Healthy Cotton";

      confidence = "98 %";

      recommendation =
      "Crop looks healthy.\nContinue regular monitoring and irrigation.";

    });

  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: Colors.green.shade50,

      appBar: AppBar(
        title: const Text(
          "Cotton Disease Detection",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.green,
      ),

      body: SingleChildScrollView(

        padding: const EdgeInsets.all(20),

        child: Column(

          children: [

            Container(

              height: 250,
              width: double.infinity,

              decoration: BoxDecoration(

                color: Colors.white,

                borderRadius: BorderRadius.circular(15),

                border: Border.all(color: Colors.green),

              ),

              child: _image == null

                  ? const Center(
                child: Text(
                  "No Image Selected",
                  style: TextStyle(fontSize: 18),
                ),
              )

                  : ClipRRect(

                borderRadius: BorderRadius.circular(15),

                child: Image.file(
                  _image!,
                  fit: BoxFit.cover,
                ),

              ),

            ),

            const SizedBox(height: 25),

            Row(

              children: [

                Expanded(

                  child: ElevatedButton.icon(

                    onPressed: () {

                      pickImage(ImageSource.camera);

                    },

                    icon: const Icon(Icons.camera_alt),

                    label: const Text("Camera"),

                  ),

                ),

                const SizedBox(width: 15),

                Expanded(

                  child: ElevatedButton.icon(

                    onPressed: () {

                      pickImage(ImageSource.gallery);

                    },

                    icon: const Icon(Icons.photo),

                    label: const Text("Gallery"),

                  ),

                ),

              ],

            ),

            const SizedBox(height: 25),

            SizedBox(

              width: double.infinity,

              height: 55,

              child: ElevatedButton(

                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                ),

                onPressed: detectDisease,

                child: const Text(
                  "Detect Disease",
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.white,
                  ),
                ),

              ),

            ),

            const SizedBox(height: 30),

            if (disease.isNotEmpty)

              Card(

                elevation: 5,

                child: Padding(

                  padding: const EdgeInsets.all(18),

                  child: Column(

                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [

                      const Text(
                        "Prediction",
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 15),

                      Text(
                        "Disease : $disease",
                        style: const TextStyle(fontSize: 18),
                      ),

                      const SizedBox(height: 10),

                      Text(
                        "Confidence : $confidence",
                        style: const TextStyle(fontSize: 18),
                      ),

                      const SizedBox(height: 10),

                      Text(
                        "Recommendation :\n$recommendation",
                        style: const TextStyle(fontSize: 18),
                      ),

                    ],

                  ),

                ),

              )

          ],

        ),

      ),

    );

  }

}