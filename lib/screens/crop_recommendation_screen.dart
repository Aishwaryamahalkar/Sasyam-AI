import 'package:flutter/material.dart';

class CropRecommendationScreen extends StatefulWidget {
  const CropRecommendationScreen({super.key});

  @override
  State<CropRecommendationScreen> createState() =>
      _CropRecommendationScreenState();
}

class _CropRecommendationScreenState
    extends State<CropRecommendationScreen> {

  final TextEditingController temperatureController =
  TextEditingController();

  final TextEditingController humidityController =
  TextEditingController();

  final TextEditingController rainfallController =
  TextEditingController();

  final TextEditingController phController =
  TextEditingController();

  String selectedSoil = "Black Soil";

  String result = "";

  void recommendCrop() {

    if (temperatureController.text.isEmpty ||
        humidityController.text.isEmpty ||
        rainfallController.text.isEmpty ||
        phController.text.isEmpty) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please fill all fields"),
          backgroundColor: Colors.red,
        ),
      );

      return;
    }

    double temp = double.parse(temperatureController.text);
    double humidity = double.parse(humidityController.text);
    double rainfall = double.parse(rainfallController.text);
    double ph = double.parse(phController.text);

    if (selectedSoil == "Black Soil" &&
        temp >= 20 &&
        temp <= 35 &&
        humidity >= 60 &&
        rainfall >= 500 &&
        ph >= 6 &&
        ph <= 8) {

      result = """
🌱 Cotton cultivation is Recommended

Expected Yield:
High

Recommended Variety:
Bt Cotton

Suggestions:
✔ Maintain regular irrigation
✔ Monitor pest attack
✔ Use balanced fertilizers
✔ Continue crop monitoring
""";

    } else {

      result = """
❌ Cotton cultivation is Not Recommended

Reason:
Current conditions are not suitable.

Suggestions:
✔ Improve soil quality
✔ Check irrigation
✔ Maintain proper pH
✔ Monitor weather conditions
""";

    }

    setState(() {});
  }

  Widget buildTextField(
      String label,
      TextEditingController controller) {

    return Padding(
      padding: const EdgeInsets.only(bottom: 18),

      child: TextField(
        controller: controller,
        keyboardType: TextInputType.number,

        decoration: InputDecoration(
          labelText: label,

          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: Colors.green.shade50,

      appBar: AppBar(
        backgroundColor: Colors.green,
        title: const Text(
          "🌾 Crop Recommendation",
          style: TextStyle(color: Colors.white),
        ),
      ),

      body: SingleChildScrollView(

        padding: const EdgeInsets.all(20),

        child: Column(

          children: [

            const Icon(
              Icons.agriculture,
              size: 90,
              color: Colors.green,
            ),

            const SizedBox(height: 15),

            const Text(
              "Enter Farm Details",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

            DropdownButtonFormField<String>(

              value: selectedSoil,

              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                labelText: "Soil Type",
              ),

              items: const [

                DropdownMenuItem(
                  value: "Black Soil",
                  child: Text("Black Soil"),
                ),

                DropdownMenuItem(
                  value: "Red Soil",
                  child: Text("Red Soil"),
                ),

                DropdownMenuItem(
                  value: "Alluvial Soil",
                  child: Text("Alluvial Soil"),
                ),

                DropdownMenuItem(
                  value: "Sandy Soil",
                  child: Text("Sandy Soil"),
                ),

              ],

              onChanged: (value) {

                setState(() {

                  selectedSoil = value!;

                });

              },
            ),

            const SizedBox(height: 20),

            buildTextField(
              "Temperature (°C)",
              temperatureController,
            ),

            buildTextField(
              "Humidity (%)",
              humidityController,
            ),

            buildTextField(
              "Rainfall (mm)",
              rainfallController,
            ),

            buildTextField(
              "Soil pH",
              phController,
            ),

            const SizedBox(height: 20),

            SizedBox(

              width: double.infinity,
              height: 55,

              child: ElevatedButton(

                onPressed: recommendCrop,

                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                ),

                child: const Text(
                  "Recommend Crop",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),

            if (result.isNotEmpty)

              Card(

                elevation: 5,

                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),

                child: Padding(

                  padding: const EdgeInsets.all(18),

                  child: Text(
                    result,
                    style: const TextStyle(
                      fontSize: 18,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}