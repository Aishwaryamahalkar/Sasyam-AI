import 'package:flutter/material.dart';
import 'crop_detection_screen.dart';
import 'crop_recommendation_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green.shade50,

      appBar: AppBar(
        backgroundColor: Colors.green,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "🌱 SASYAM AI",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [

              // Top Welcome Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),

                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.green.shade700,
                      Colors.green.shade400,
                    ],
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),

                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    CircleAvatar(
                      radius: 32,
                      backgroundColor: Colors.white,
                      child: Icon(
                        Icons.person,
                        color: Colors.green,
                        size: 35,
                      ),
                    ),

                    SizedBox(height: 18),

                    Text(
                      "Welcome Farmer 👋",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 8),

                    Text(
                      "AI Powered Cotton Farming Assistant",
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              const Text(
                "Our Services",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              buildCard(
                context,
                Icons.local_florist,
                "Cotton Disease Detection",
                "Detect cotton diseases using AI",
              ),

              buildCard(
                context,
                Icons.agriculture,
                "Cotton Crop Recommendation",
                "Get smart crop recommendations",
              ),

              buildCard(
                context,
                Icons.cloud,
                "Weather",
                "Weather updates (Coming Soon)",
              ),

              buildCard(
                context,
                Icons.currency_rupee,
                "Market Prices",
                "Latest cotton market prices",
              ),

              buildCard(
                context,
                Icons.person,
                "Profile",
                "Farmer profile",
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildCard(
      BuildContext context,
      IconData icon,
      String title,
      String subtitle,
      ) {
    return Card(
      elevation: 6,
      margin: const EdgeInsets.only(bottom: 18),

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),

      child: ListTile(
        contentPadding: const EdgeInsets.all(18),

        leading: CircleAvatar(
          radius: 28,
          backgroundColor: Colors.green.shade100,
          child: Icon(
            icon,
            color: Colors.green,
            size: 30,
          ),
        ),

        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),

        subtitle: Padding(
          padding: const EdgeInsets.only(top: 5),
          child: Text(subtitle),
        ),

        trailing: const Icon(
          Icons.arrow_forward_ios,
          color: Colors.green,
        ),

        onTap: () {

          if (title == "Cotton Disease Detection") {

            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const CropDetectionScreen(),
              ),
            );

          } else if (title == "Cotton Crop Recommendation") {

            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const CropRecommendationScreen(),
              ),
            );

          } else {

            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text("$title feature is coming soon"),
              ),
            );

          }
        },
      ),
    );
  }
}
