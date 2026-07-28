import 'package:flutter/material.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController mobileController = TextEditingController();
  final TextEditingController villageController = TextEditingController();
  final TextEditingController farmSizeController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  bool hidePassword = true;
  bool hideConfirmPassword = true;

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    mobileController.dispose();
    villageController.dispose();
    farmSizeController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  void registerUser() {

    if (nameController.text.isEmpty ||
        emailController.text.isEmpty ||
        mobileController.text.isEmpty ||
        villageController.text.isEmpty ||
        farmSizeController.text.isEmpty ||
        passwordController.text.isEmpty ||
        confirmPasswordController.text.isEmpty) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please fill all fields"),
          backgroundColor: Colors.red,
        ),
      );

      return;
    }

    if (passwordController.text != confirmPasswordController.text) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Passwords do not match"),
          backgroundColor: Colors.red,
        ),
      );

      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Registration Successful (Demo)"),
        backgroundColor: Colors.green,
      ),
    );

    Navigator.pop(context);
  }

  Widget buildTextField(
      String label,
      IconData icon,
      TextEditingController controller,
      {bool obscure = false,
        bool showToggle = false,
        VoidCallback? toggle}) {

    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: TextField(
        controller: controller,
        obscureText: obscure,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon),
          suffixIcon: showToggle
              ? IconButton(
            icon: Icon(
              obscure
                  ? Icons.visibility
                  : Icons.visibility_off,
            ),
            onPressed: toggle,
          )
              : null,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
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
        title: const Text("Register"),
        backgroundColor: Colors.green,
      ),

      body: SingleChildScrollView(

        padding: const EdgeInsets.all(20),

        child: Column(

          children: [

            const SizedBox(height: 15),

            const Icon(
              Icons.agriculture,
              size: 90,
              color: Colors.green,
            ),

            const SizedBox(height: 15),

            const Text(
              "Create Your Account",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

            buildTextField(
              "Full Name",
              Icons.person,
              nameController,
            ),

            buildTextField(
              "Email",
              Icons.email,
              emailController,
            ),

            buildTextField(
              "Mobile Number",
              Icons.phone,
              mobileController,
            ),

            buildTextField(
              "Village",
              Icons.location_city,
              villageController,
            ),

            buildTextField(
              "Farm Size (Acres)",
              Icons.grass,
              farmSizeController,
            ),

            buildTextField(
              "Password",
              Icons.lock,
              passwordController,
              obscure: hidePassword,
              showToggle: true,
              toggle: () {
                setState(() {
                  hidePassword = !hidePassword;
                });
              },
            ),

            buildTextField(
              "Confirm Password",
              Icons.lock_outline,
              confirmPasswordController,
              obscure: hideConfirmPassword,
              showToggle: true,
              toggle: () {
                setState(() {
                  hideConfirmPassword = !hideConfirmPassword;
                });
              },
            ),

            const SizedBox(height: 20),

            SizedBox(

              width: double.infinity,
              height: 55,

              child: ElevatedButton(

                onPressed: registerUser,

                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                ),

                child: const Text(
                  "Register",
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.white,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            TextButton(

              onPressed: () {
                Navigator.pop(context);
              },

              child: const Text(
                "Already have an account? Login",
              ),
            )

          ],
        ),
      ),
    );
  }
}